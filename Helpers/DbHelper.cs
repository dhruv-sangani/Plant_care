using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Web;
using System.Web.UI.WebControls;

namespace Plant_care
{
    /// <summary>
    /// Shared database, configuration, notification, and UI alert helpers.
    /// </summary>
    public static class DbHelper
    {
        private static readonly object SchemaLock = new object();
        private static bool _schemaChecked = false;

        public static string ConnectionString
        {
            get
            {
                EnsureSchema();
                return ConfigurationManager.ConnectionStrings["PlantCareConn"].ConnectionString;
            }
        }

        /// <summary>
        /// Idempotently verifies extended columns/tables exist in the attached database.
        /// </summary>
        public static void EnsureSchema()
        {
            if (_schemaChecked) return;

            lock (SchemaLock)
            {
                if (_schemaChecked) return;

                try
                {
                    string connStr = ConfigurationManager.ConnectionStrings["PlantCareConn"].ConnectionString;
                    using (SqlConnection con = new SqlConnection(connStr))
                    {
                        con.Open();
                        string[] statements = new[]
                        {
                            @"IF COL_LENGTH('dbo.Users', 'NotifyWaterAlerts') IS NULL
                                ALTER TABLE dbo.Users ADD NotifyWaterAlerts BIT NOT NULL CONSTRAINT DF_Users_NotifyWater DEFAULT (1);
                              IF COL_LENGTH('dbo.Users', 'NotifyEmailAlerts') IS NULL
                                ALTER TABLE dbo.Users ADD NotifyEmailAlerts BIT NOT NULL CONSTRAINT DF_Users_NotifyEmail DEFAULT (1);
                              IF COL_LENGTH('dbo.Users', 'NotifyCareTips') IS NULL
                                ALTER TABLE dbo.Users ADD NotifyCareTips BIT NOT NULL CONSTRAINT DF_Users_NotifyTips DEFAULT (1);",
                            @"IF COL_LENGTH('dbo.SystemPlants', 'IsPetFriendly') IS NULL
                                ALTER TABLE dbo.SystemPlants ADD IsPetFriendly BIT NOT NULL CONSTRAINT DF_SystemPlants_PetFriendly DEFAULT (0);
                              IF COL_LENGTH('dbo.SystemPlants', 'IsAirPurifying') IS NULL
                                ALTER TABLE dbo.SystemPlants ADD IsAirPurifying BIT NOT NULL CONSTRAINT DF_SystemPlants_AirPurifying DEFAULT (1);
                              IF COL_LENGTH('dbo.SystemPlants', 'CareDifficulty') IS NULL
                                ALTER TABLE dbo.SystemPlants ADD CareDifficulty NVARCHAR(30) NOT NULL CONSTRAINT DF_SystemPlants_Difficulty DEFAULT ('Easy');",
                            @"IF COL_LENGTH('dbo.UserPlants', 'FertilizerSchedule') IS NULL
                                ALTER TABLE dbo.UserPlants ADD FertilizerSchedule NVARCHAR(80) NOT NULL CONSTRAINT DF_UserPlants_Fertilizer DEFAULT ('Once a Month');
                              IF COL_LENGTH('dbo.UserPlants', 'OptimalTemp') IS NULL
                                ALTER TABLE dbo.UserPlants ADD OptimalTemp NVARCHAR(60) NOT NULL CONSTRAINT DF_UserPlants_Temp DEFAULT ('18°C - 24°C');
                              IF COL_LENGTH('dbo.UserPlants', 'LastWateredDate') IS NULL
                                ALTER TABLE dbo.UserPlants ADD LastWateredDate DATE NULL;",
                            @"IF COL_LENGTH('dbo.Notifications', 'IsRead') IS NULL
                                ALTER TABLE dbo.Notifications ADD IsRead BIT NOT NULL CONSTRAINT DF_Notifications_IsRead DEFAULT (0);",
                            @"IF COL_LENGTH('dbo.ContactMessages', 'IsRead') IS NULL
                                ALTER TABLE dbo.ContactMessages ADD IsRead BIT NOT NULL CONSTRAINT DF_ContactMessages_IsRead DEFAULT (0);",
                            @"IF OBJECT_ID('dbo.CareTips', 'U') IS NULL
                              BEGIN
                                  CREATE TABLE dbo.CareTips (
                                      TipId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
                                      Title NVARCHAR(120) NOT NULL,
                                      Summary NVARCHAR(400) NOT NULL,
                                      DetailedGuide NVARCHAR(1500) NULL,
                                      Category NVARCHAR(50) NOT NULL CONSTRAINT DF_CareTips_Category DEFAULT ('General'),
                                      IconType NVARCHAR(40) NOT NULL CONSTRAINT DF_CareTips_Icon DEFAULT ('Water'),
                                      CreatedAt DATETIME NOT NULL CONSTRAINT DF_CareTips_CreatedAt DEFAULT (GETDATE())
                                  );
                              END"
                        };

                        foreach (string stmt in statements)
                        {
                            using (SqlCommand cmd = new SqlCommand(stmt, con))
                            {
                                cmd.ExecuteNonQuery();
                            }
                        }
                    }
                }
                catch
                {
                    // Allow normal query error handling to report connection issues if DB is unavailable
                }

                _schemaChecked = true;
            }
        }

        public static string GetSetting(string key, string defaultValue = "")
        {
            try
            {
                using (SqlConnection con = new SqlConnection(ConnectionString))
                {
                    con.Open();
                    using (SqlCommand cmd = new SqlCommand("SELECT SettingValue FROM SystemSettings WHERE SettingKey = @Key", con))
                    {
                        cmd.Parameters.AddWithValue("@Key", key);
                        object val = cmd.ExecuteScalar();
                        return val != null && val != DBNull.Value ? val.ToString() : defaultValue;
                    }
                }
            }
            catch
            {
                return defaultValue;
            }
        }

        public static void SetSetting(string key, string value)
        {
            using (SqlConnection con = new SqlConnection(ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "IF EXISTS (SELECT 1 FROM SystemSettings WHERE SettingKey = @Key) " +
                    "UPDATE SystemSettings SET SettingValue = @Val WHERE SettingKey = @Key " +
                    "ELSE INSERT INTO SystemSettings (SettingKey, SettingValue) VALUES (@Key, @Val)", con))
                {
                    cmd.Parameters.AddWithValue("@Key", key);
                    cmd.Parameters.AddWithValue("@Val", value ?? "");
                    cmd.ExecuteNonQuery();
                }
            }
        }

        public static Dictionary<string, string> GetAllSettings()
        {
            var dict = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
            using (SqlConnection con = new SqlConnection(ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand("SELECT SettingKey, SettingValue FROM SystemSettings", con))
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        dict[dr["SettingKey"].ToString()] = dr["SettingValue"].ToString();
                    }
                }
            }
            return dict;
        }

        public static bool IsMaintenanceMode()
        {
            return GetSetting("MaintenanceMode", "False").Equals("True", StringComparison.OrdinalIgnoreCase);
        }

        public static bool IsRegistrationOpen()
        {
            return !GetSetting("RegistrationOpen", "True").Equals("False", StringComparison.OrdinalIgnoreCase);
        }

        public static void AddNotification(int userId, string title, string description, string notifType = "Info")
        {
            using (SqlConnection con = new SqlConnection(ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Notifications (UserId, Title, Description, NotifType, IsRead) VALUES (@UserId, @Title, @Desc, @Type, 0)", con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@Title", title);
                    cmd.Parameters.AddWithValue("@Desc", description);
                    cmd.Parameters.AddWithValue("@Type", notifType);
                    cmd.ExecuteNonQuery();
                }
            }
        }

        public static int GetUnreadUserNotificationCount(int userId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(ConnectionString))
                {
                    con.Open();
                    using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Notifications WHERE UserId = @UserId AND IsRead = 0", con))
                    {
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        return Convert.ToInt32(cmd.ExecuteScalar());
                    }
                }
            }
            catch
            {
                return 0;
            }
        }

        public static int GetUnreadAdminNotificationCount()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(ConnectionString))
                {
                    con.Open();
                    using (SqlCommand cmd = new SqlCommand(
                        "SELECT (SELECT COUNT(*) FROM Notifications WHERE IsRead = 0) + (SELECT COUNT(*) FROM ContactMessages WHERE IsRead = 0)", con))
                    {
                        return Convert.ToInt32(cmd.ExecuteScalar());
                    }
                }
            }
            catch
            {
                return 0;
            }
        }

        public static void ShowAlert(Label lbl, string message, bool isError = false)
        {
            if (lbl == null) return;
            lbl.Text = HttpUtility.HtmlEncode(message);
            lbl.Attributes["style"] = isError
                ? "display:block; background:#FEE2E2; color:#B91C1C; border:1px solid #FECACA; padding:10px 14px; border-radius:8px; margin-bottom:16px; font-size:0.86rem; font-weight:500;"
                : "display:block; background:#DCFCE7; color:#166534; border:1px solid #BBF7D0; padding:10px 14px; border-radius:8px; margin-bottom:16px; font-size:0.86rem; font-weight:500;";
            lbl.Visible = true;
        }

        public static string ResolvePlantImage(object imagePathObj)
        {
            string raw = imagePathObj == null || imagePathObj == DBNull.Value ? "" : imagePathObj.ToString().Trim();
            if (string.IsNullOrEmpty(raw))
                return "image/Money_Plant.png";

            raw = raw.Replace("\\", "/").TrimStart('~', '/');
            if (HttpContext.Current != null)
            {
                string physical = HttpContext.Current.Server.MapPath("~/" + raw);
                if (File.Exists(physical))
                {
                    return raw;
                }
            }
            return "image/Money_Plant.png";
        }
    }
}
