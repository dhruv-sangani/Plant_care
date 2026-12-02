<%@ Page Title="Our Plants" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Plants.aspx.cs" Inherits="Plant_care.Plants" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .catalog-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 30px;
        }
        .catalog-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 24px;
        }
        .catalog-search-box {
            position: relative;
            width: 280px;
            max-width: 100%;
        }
        @media (max-width: 768px) {
            .catalog-container {
                margin: 24px auto;
                padding: 0 16px;
            }
            .catalog-search-box {
                width: 100%;
            }
        }
        .plant-modal-header {
            display: flex;
            gap: 16px;
            align-items: center;
            margin-bottom: 16px;
        }
        .plant-modal-specs {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
            margin-bottom: 16px;
            font-size: 0.83rem;
        }
        .plant-modal-actions {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }
        @media (max-width: 520px) {
            .plant-modal-header {
                flex-direction: column;
                align-items: flex-start;
            }
            .plant-modal-specs {
                grid-template-columns: 1fr;
            }
            .plant-modal-actions > * {
                flex: 1 1 100%;
                text-align: center;
            }
        }
        .filter-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin: 24px 0 32px 0;
            flex-wrap: wrap;
            gap: 16px;
        }
        .filter-pills {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        .filter-pill {
            padding: 8px 16px;
            border-radius: 20px;
            border: 1px solid var(--border-color);
            background: #FFFFFF;
            font-size: 0.85rem;
            font-weight: 500;
            color: #4B5563;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s;
        }
        .filter-pill.active, .filter-pill:hover {
            background: var(--primary-green);
            color: #FFFFFF;
            border-color: var(--primary-green);
        }
        .sort-select {
            height: 38px;
            padding: 6px 12px;
            border-radius: 8px;
            border: 1px solid var(--border-color);
            outline: none;
            background: #FFFFFF;
            font-size: 0.85rem;
            color: #374151;
        }
        .catalog-card-meta {
            display: flex;
            gap: 6px;
            flex-wrap: wrap;
            justify-content: center;
            margin-top: 6px;
        }
        .catalog-mini-pill {
            font-size: 0.7rem;
            padding: 2px 8px;
            border-radius: 12px;
            background: #E8F5E9;
            color: var(--primary-green);
            font-weight: 600;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="catalog-container">
        <div class="catalog-header">
            <div style="flex: 1; min-width: min(260px, 100%);">
                <h1 style="font-size: 2.2rem; font-weight: 800; color: #164228; margin-bottom: 8px;">Our Plants</h1>
                <p style="color: var(--text-secondary); font-size: 0.95rem; max-width: 500px; margin-bottom: 16px;">
                    Explore a wide variety of indoor and outdoor plants perfect for your home, office and every space.
                </p>
                <div class="catalog-search-box">
                    <svg viewBox="0 0 24 24" width="16" height="16" fill="#9CA3AF" style="position:absolute; left:12px; top:12px;"><path d="M15.5 14h-.79l-.28-.27A6.471 6.471 0 0 0 16 9.5 6.5 6.5 0 1 0 9.5 16c1.61 0 3.09-.59 4.23-1.57l.27.28v.79l5 4.99L20.49 19l-4.99-5zm-6 0C7.01 14 5 11.99 5 9.5S7.01 5 9.5 5 14 7.01 14 9.5 11.99 14 9.5 14z"/></svg>
                    <input type="text" id="plantSearchInput" placeholder="Search plants..." class="form-control" style="border-radius: 20px; padding-left: 36px; height: 40px;" />
                </div>
            </div>

            <div class="hero-image-wrap" style="max-width: 380px; width: 100%;">
                <img src="image/Our_Plant.jpeg" alt="Our Plants" style="max-width: 360px; width: 100%; height: auto; object-fit: contain; border-radius: 12px;" />
            </div>
        </div>

        <!-- Filter and Sort bar -->
        <div class="filter-bar">
            <div class="filter-pills" id="filterPills">
                <span class="filter-pill active" role="button" tabindex="0" data-filter="all">All Plants</span>
                <span class="filter-pill" role="button" tabindex="0" data-filter="low-light">Low Light</span>
                <span class="filter-pill" role="button" tabindex="0" data-filter="bright-light">Bright Light</span>
                <span class="filter-pill" role="button" tabindex="0" data-filter="air-purifying">Air Purifying</span>
                <span class="filter-pill" role="button" tabindex="0" data-filter="easy-to-care">Easy to Care</span>
                <span class="filter-pill" role="button" tabindex="0" data-filter="pet-friendly">Pet Friendly</span>
            </div>
            <div>
                <label for="plantSortSelect" style="font-size: 0.85rem; color: var(--text-secondary); margin-right: 6px;">Sort by:</label>
                <select id="plantSortSelect" class="sort-select">
                    <option value="popularity">Popularity</option>
                    <option value="name">Name A-Z</option>
                    <option value="watering">Watering Frequency</option>
                </select>
            </div>
        </div>

        <!-- Database-Driven Plants Catalog Grid -->
        <div class="plants-grid" id="plantsGrid">
            <asp:Repeater ID="rptCatalogPlants" runat="server">
                <ItemTemplate>
                    <div class="plant-card"
                         role="button"
                         tabindex="0"
                         style="cursor:pointer;"
                         data-id='<%# Eval("SystemPlantId") %>'
                         data-name='<%# Server.HtmlEncode(Eval("CommonName").ToString()) %>'
                         data-botanical='<%# Server.HtmlEncode(Eval("BotanicalName").ToString()) %>'
                         data-category='<%# Server.HtmlEncode(Eval("Category").ToString()) %>'
                         data-water='<%# Server.HtmlEncode(Eval("WateringLabel").ToString()) %>'
                         data-sun='<%# Server.HtmlEncode(Eval("SunlightNeeds").ToString()) %>'
                         data-temp='<%# Server.HtmlEncode(Eval("OptimalTemp").ToString()) %>'
                         data-diff='<%# Server.HtmlEncode(Eval("CareDifficulty").ToString()) %>'
                         data-pet='<%# Convert.ToBoolean(Eval("IsPetFriendly")) ? "Yes" : "No" %>'
                         data-air='<%# Convert.ToBoolean(Eval("IsAirPurifying")) ? "Yes" : "No" %>'
                         data-desc='<%# Server.HtmlEncode(Eval("Description").ToString()) %>'
                         data-img='<%# Server.HtmlEncode(Eval("ImagePath").ToString()) %>'
                         data-tags='<%# Server.HtmlEncode(Eval("FilterTags").ToString()) %>'
                         data-popularity='<%# Eval("SystemPlantId") %>'
                         data-watering='<%# Eval("WateringDaysNumeric") %>'
                         onclick="openPlantModal(this)">
                        <img src='<%# Server.HtmlEncode(Eval("ImagePath").ToString()) %>' alt='<%# Server.HtmlEncode(Eval("CommonName").ToString()) %>' class="plant-card-img" onerror="this.src='image/Money_Plant.png'" />
                        <div class="plant-card-title"><%# Server.HtmlEncode(Eval("CommonName").ToString()) %></div>
                        <div class="plant-card-species"><%# Server.HtmlEncode(Eval("Category").ToString()) %> &bull; <%# Server.HtmlEncode(Eval("SunlightNeeds").ToString()) %></div>
                        <div class="catalog-card-meta">
                            <span class="catalog-mini-pill"><%# Server.HtmlEncode(Eval("WateringLabel").ToString()) %></span>
                            <%# Convert.ToBoolean(Eval("IsPetFriendly")) ? "<span class='catalog-mini-pill' style='background:#E0F2FE;color:#0369A1;'>Pet Friendly</span>" : "" %>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div id="noPlantsMsg" style="display:none; text-align:center; padding:48px 20px; color:var(--text-secondary); font-size:0.95rem;">
            No plants found matching your filter or search.
        </div>
    </div>

    <!-- Plant Care Details Modal -->
    <div id="plantDetailModal" class="modal-backdrop" style="display:none;" onclick="if(event.target===this) closePlantModal()">
        <div class="modal-card" style="max-width: 500px; text-align:left;">
            <div class="plant-modal-header">
                <img id="mPlantImg" src="image/Money_Plant.png" alt="Plant" style="width:88px; height:88px; object-fit:contain; border-radius:10px; background:#F9FAFB; padding:6px; border:1px solid #E5E7EB; flex-shrink:0;" />
                <div style="min-width:0;">
                    <h3 id="mPlantName" style="font-size:1.3rem; font-weight:800; color:#111827;"></h3>
                    <div id="mPlantBotanical" style="font-size:0.85rem; color:#6B7280; font-style:italic;"></div>
                    <span id="mPlantCat" class="badge-count-pill" style="margin-top:6px;"></span>
                </div>
            </div>
            <div class="plant-modal-specs">
                <div style="background:#F9FAFB; padding:10px; border-radius:8px; border:1px solid #E5E7EB;"><strong>Watering:</strong> <span id="mPlantWater"></span></div>
                <div style="background:#F9FAFB; padding:10px; border-radius:8px; border:1px solid #E5E7EB;"><strong>Sunlight:</strong> <span id="mPlantSun"></span></div>
                <div style="background:#F9FAFB; padding:10px; border-radius:8px; border:1px solid #E5E7EB;"><strong>Temp:</strong> <span id="mPlantTemp"></span></div>
                <div style="background:#F9FAFB; padding:10px; border-radius:8px; border:1px solid #E5E7EB;"><strong>Pet Friendly:</strong> <span id="mPlantPet"></span></div>
            </div>
            <p id="mPlantDesc" style="font-size:0.88rem; color:#4B5563; line-height:1.55; margin-bottom:20px;"></p>
            <div class="plant-modal-actions">
                <a id="mAddPlantLink" href="Login.aspx" class="btn-primary" style="flex:1; text-align:center;">+ Add to My Collection</a>
                <button type="button" class="btn-outline" onclick="closePlantModal()">Close</button>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        var isUserLoggedIn = <%= (Session["UserId"] != null).ToString().ToLower() %>;

        function openPlantModal(card) {
            var id = card.getAttribute('data-id');
            document.getElementById('mPlantImg').src = card.getAttribute('data-img') || 'image/Money_Plant.png';
            document.getElementById('mPlantName').textContent = card.getAttribute('data-name');
            document.getElementById('mPlantBotanical').textContent = card.getAttribute('data-botanical') || 'Houseplant';
            document.getElementById('mPlantCat').textContent = card.getAttribute('data-category');
            document.getElementById('mPlantWater').textContent = card.getAttribute('data-water');
            document.getElementById('mPlantSun').textContent = card.getAttribute('data-sun');
            document.getElementById('mPlantTemp').textContent = card.getAttribute('data-temp');
            document.getElementById('mPlantPet').textContent = card.getAttribute('data-pet');
            document.getElementById('mPlantDesc').textContent = card.getAttribute('data-desc') || 'Great choice for home and office greenery.';
            var addLink = document.getElementById('mAddPlantLink');
            addLink.href = isUserLoggedIn ? ('AddPlant.aspx?sysId=' + encodeURIComponent(id)) : ('Login.aspx?returnUrl=' + encodeURIComponent('AddPlant.aspx?sysId=' + id));
            document.getElementById('plantDetailModal').style.display = 'flex';
        }

        function closePlantModal() {
            document.getElementById('plantDetailModal').style.display = 'none';
        }

        (function () {
            var pills = document.querySelectorAll('#filterPills .filter-pill');
            var sortSelect = document.getElementById('plantSortSelect');
            var searchInput = document.getElementById('plantSearchInput');
            var grid = document.getElementById('plantsGrid');
            var noPlantsMsg = document.getElementById('noPlantsMsg');
            var cards = Array.prototype.slice.call(grid.querySelectorAll('.plant-card'));
            var activeFilter = 'all';

            function applyFilterAndSort() {
                var query = (searchInput.value || '').trim().toLowerCase();
                var sortBy = sortSelect.value;

                var sortedCards = cards.slice().sort(function (a, b) {
                    if (sortBy === 'name') {
                        var nameA = a.querySelector('.plant-card-title').textContent.trim().toLowerCase();
                        var nameB = b.querySelector('.plant-card-title').textContent.trim().toLowerCase();
                        return nameA.localeCompare(nameB);
                    }
                    if (sortBy === 'watering') {
                        var watA = parseInt(a.getAttribute('data-watering'), 10);
                        var watB = parseInt(b.getAttribute('data-watering'), 10);
                        if (watA !== watB) return watA - watB;
                    }
                    return parseInt(a.getAttribute('data-popularity'), 10) - parseInt(b.getAttribute('data-popularity'), 10);
                });

                var visibleCount = 0;
                sortedCards.forEach(function (card) {
                    var tags = (card.getAttribute('data-tags') || '').split(' ');
                    var title = card.querySelector('.plant-card-title').textContent.toLowerCase();
                    var desc = (card.getAttribute('data-desc') || '').toLowerCase() + ' ' + card.querySelector('.plant-card-species').textContent.toLowerCase();

                    var matchesFilter = (activeFilter === 'all') || (tags.indexOf(activeFilter) !== -1);
                    var matchesSearch = !query || title.indexOf(query) !== -1 || desc.indexOf(query) !== -1;

                    if (matchesFilter && matchesSearch) {
                        card.style.display = '';
                        visibleCount++;
                    } else {
                        card.style.display = 'none';
                    }
                    grid.appendChild(card);
                });

                noPlantsMsg.style.display = visibleCount === 0 ? 'block' : 'none';
            }

            pills.forEach(function (pill) {
                function selectPill() {
                    pills.forEach(function (p) { p.classList.remove('active'); });
                    pill.classList.add('active');
                    activeFilter = pill.getAttribute('data-filter');
                    applyFilterAndSort();
                }

                pill.addEventListener('click', selectPill);
                pill.addEventListener('keydown', function (e) {
                    if (e.key === 'Enter' || e.key === ' ') {
                        e.preventDefault();
                        selectPill();
                    }
                });
            });

            sortSelect.addEventListener('change', applyFilterAndSort);
            searchInput.addEventListener('input', applyFilterAndSort);
            searchInput.addEventListener('keydown', function (e) {
                if (e.key === 'Enter') {
                    e.preventDefault();
                }
            });

            if (cards.length === 0) {
                noPlantsMsg.style.display = 'block';
            }
        })();
    </script>
</asp:Content>
