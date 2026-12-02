<%@ Page Title="Water Reminders Calendar" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Reminders.aspx.cs" Inherits="Plant_care.Reminders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Water Reminders Calendar
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .calendar-layout {
            display: grid;
            grid-template-columns: 1.15fr 1fr;
            gap: 28px;
            align-items: start;
        }
        @media (max-width: 900px) {
            .calendar-layout {
                grid-template-columns: 1fr;
            }
        }
        .calendar-table {
            width: 100%;
            text-align: center;
            border-collapse: separate;
            border-spacing: 6px;
        }
        .calendar-table th {
            font-size: 0.8rem;
            color: var(--text-secondary);
            padding: 8px;
            font-weight: 600;
        }
        .calendar-day {
            position: relative;
            width: 38px;
            height: 38px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            font-size: 0.85rem;
            font-weight: 500;
            color: #374151;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s;
        }
        .calendar-day:hover {
            background: #E5E7EB;
        }
        .calendar-day.has-event {
            background: #E8F5E9;
            color: #166534;
            font-weight: 600;
        }
        .calendar-day.today {
            border: 1.5px solid var(--primary-green);
        }
        .calendar-day.active {
            background: var(--primary-green);
            color: #FFFFFF;
            font-weight: 700;
        }
        .calendar-day.has-event::after {
            content: '';
            width: 5px;
            height: 5px;
            background: var(--primary-green);
            border-radius: 50%;
            position: absolute;
            bottom: 3px;
            left: 50%;
            transform: translateX(-50%);
        }
        .calendar-day.active.has-event::after {
            background: #FFFFFF;
        }
        .task-card {
            background: #F9FAFB;
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 14px 16px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 12px;
        }
        @media (max-width: 600px) {
            .calendar-table {
                border-spacing: 2px;
            }
            .calendar-table th {
                font-size: 0.72rem;
                padding: 4px 2px;
            }
            .calendar-day {
                width: 32px;
                height: 32px;
                font-size: 0.78rem;
            }
        }
        .task-status-icon {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .task-status-icon.done {
            background: #DEF7EC;
            color: #03543F;
        }
        .task-status-icon.pending {
            background: #E5E7EB;
            color: #6B7280;
        }
        .cal-nav-btn {
            font-size: 0.85rem;
            font-weight: 600;
            color: var(--primary-green);
            text-decoration: none;
            padding: 4px 10px;
            border-radius: 6px;
            border: 1px solid var(--border-color);
            background: #FFFFFF;
        }
        .cal-nav-btn:hover {
            background: #E8F5E9;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <div class="calendar-layout">
        <!-- Left: Dynamic Month Calendar -->
        <div class="card">
            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom: 18px; flex-wrap:wrap; gap:10px;">
                <h2 style="font-size: 1.25rem; font-weight: 700; color: #111827;">
                    <asp:Label ID="lblMonthYear" runat="server" />
                </h2>
                <div style="display:flex; gap:8px; align-items:center;">
                    <asp:LinkButton ID="lnkPrevMonth" runat="server" CssClass="cal-nav-btn" OnClick="lnkPrevMonth_Click" CausesValidation="false">&lt; Prev</asp:LinkButton>
                    <asp:LinkButton ID="lnkTodayMonth" runat="server" CssClass="cal-nav-btn" OnClick="lnkTodayMonth_Click" CausesValidation="false">Today</asp:LinkButton>
                    <asp:LinkButton ID="lnkNextMonth" runat="server" CssClass="cal-nav-btn" OnClick="lnkNextMonth_Click" CausesValidation="false">Next &gt;</asp:LinkButton>
                </div>
            </div>

            <table class="calendar-table">
                <thead>
                    <tr>
                        <th>Sun</th><th>Mon</th><th>Tue</th><th>Wed</th><th>Thu</th><th>Fri</th><th>Sat</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Literal ID="litCalendarBody" runat="server" />
                </tbody>
            </table>

            <div style="margin-top: 14px; font-size: 0.78rem; color: var(--text-secondary); display:flex; gap:16px; flex-wrap:wrap;">
                <span>&#9679; Green highlight/dot = Scheduled reminders</span>
                <span>Click any day to filter tasks</span>
            </div>
        </div>

        <!-- Right: Reminders List -->
        <div class="card">
            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom: 18px; flex-wrap:wrap; gap:8px;">
                <h3 style="font-size: 1.15rem; font-weight: 700; color: #111827;">
                    <asp:Label ID="lblListHeading" runat="server" Text="All Reminders" />
                </h3>
                <asp:LinkButton ID="lnkShowAll" runat="server" Visible="false" CssClass="cal-nav-btn" OnClick="lnkShowAll_Click" CausesValidation="false">Show All</asp:LinkButton>
            </div>

            <asp:Repeater ID="rptReminders" runat="server" OnItemCommand="rptReminders_ItemCommand">
                <ItemTemplate>
                    <div class="task-card">
                        <div style="display:flex; align-items:center; gap:14px; min-width:0; flex:1 1 200px;">
                            <div class='<%# Convert.ToBoolean(Eval("IsCompleted")) ? "task-status-icon done" : "task-status-icon pending" %>'>
                                <svg viewBox="0 0 24 24" width="18" height="18" fill="currentColor"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z"/></svg>
                            </div>
                            <div>
                                <div style="font-weight: 600; color: #111827; font-size: 0.9rem;"><%# Server.HtmlEncode(Eval("Title").ToString()) %></div>
                                <div style="font-size: 0.78rem; color: var(--text-secondary);">
                                    <%# Convert.ToDateTime(Eval("ReminderDate")).ToString("MMM dd, yyyy") %> &bull;
                                    <%# Convert.ToBoolean(Eval("IsCompleted"))
                                        ? "Completed at " + Server.HtmlEncode(Eval("CompletedAt").ToString())
                                        : Server.HtmlEncode(Eval("ReminderTime").ToString()) + " (" + Server.HtmlEncode(Eval("TaskType").ToString()) + ")" %>
                                </div>
                            </div>
                        </div>
                        <div style="display:flex; gap:6px; align-items:center;">
                            <asp:Button ID="btnComplete" runat="server" Text="Done" CommandName="Complete" CommandArgument='<%# Eval("ReminderId") %>'
                                Visible='<%# !Convert.ToBoolean(Eval("IsCompleted")) %>'
                                CssClass="btn-primary" style="padding:5px 12px; font-size:0.78rem;" CausesValidation="false" />
                            <asp:Button ID="btnReopen" runat="server" Text="Undo" CommandName="Reopen" CommandArgument='<%# Eval("ReminderId") %>'
                                Visible='<%# Convert.ToBoolean(Eval("IsCompleted")) %>'
                                CssClass="btn-outline" style="padding:5px 10px; font-size:0.76rem;" CausesValidation="false" />
                            <asp:LinkButton ID="lnkDeleteRem" runat="server" CssClass="btn-icon delete" ToolTip="Delete Reminder"
                                CommandName="DeleteReminder" CommandArgument='<%# Eval("ReminderId") %>'
                                OnClientClick="return confirm('Delete this reminder?');" CausesValidation="false">
                                <svg viewBox="0 0 24 24" width="15" height="15" fill="currentColor"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>
                            </asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Label ID="lblNoReminders" runat="server" Visible="false" Text="No reminders found for this selection. Add one below!" style="display:block; color:var(--text-secondary); font-size:0.88rem; margin-bottom:14px;" />

            <asp:Panel ID="pnlAddReminder" runat="server" Visible="false" style="background:#F9FAFB; border:1px solid var(--border-color); border-radius:10px; padding:16px; margin-bottom:12px;">
                <div class="form-group" style="margin-bottom:12px;">
                    <label class="form-label" for="txtRemTitle">Reminder Title</label>
                    <asp:TextBox ID="txtRemTitle" runat="server" CssClass="form-control" placeholder="e.g. Water Snake Plant" />
                </div>
                <div class="form-row" style="margin-bottom:12px;">
                    <div class="form-group" style="margin-bottom:0;">
                        <label class="form-label" for="ddlPlant">Plant (Optional)</label>
                        <asp:DropDownList ID="ddlPlant" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group" style="margin-bottom:0;">
                        <label class="form-label" for="ddlTaskType">Task Type</label>
                        <asp:DropDownList ID="ddlTaskType" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Water" Value="Water" />
                            <asp:ListItem Text="Fertilize" Value="Fertilize" />
                            <asp:ListItem Text="Prune" Value="Prune" />
                            <asp:ListItem Text="Repot" Value="Repot" />
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-row" style="margin-bottom:12px;">
                    <div class="form-group" style="margin-bottom:0;">
                        <label class="form-label" for="txtRemDate">Reminder Date</label>
                        <asp:TextBox ID="txtRemDate" runat="server" TextMode="Date" CssClass="form-control" />
                    </div>
                    <div class="form-group" style="margin-bottom:0;">
                        <label class="form-label" for="txtRemTime">Time</label>
                        <asp:TextBox ID="txtRemTime" runat="server" CssClass="form-control" Text="09:00 AM" />
                    </div>
                </div>
                <div style="display:flex; gap:10px; flex-wrap:wrap;">
                    <asp:Button ID="btnSaveReminder" runat="server" Text="Save Reminder" CssClass="btn-primary" style="flex:1; height:40px;" OnClick="btnSaveReminder_Click" CausesValidation="false" />
                    <asp:Button ID="btnCancelReminder" runat="server" Text="Cancel" CssClass="btn-outline" style="flex:1; height:40px;" OnClick="btnCancelReminder_Click" CausesValidation="false" />
                </div>
            </asp:Panel>

            <asp:Button ID="btnShowAddReminder" runat="server" Text="+ Add Reminder" CssClass="btn-primary" style="width: 100%; height: 42px; margin-top: 10px;" OnClick="btnShowAddReminder_Click" CausesValidation="false" />
        </div>
    </div>
</asp:Content>
