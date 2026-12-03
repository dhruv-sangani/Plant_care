<%@ Page Title="Care Types" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CareTypes.aspx.cs" Inherits="Plant_care.CareTypes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .care-types-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 30px;
        }
        .care-grid {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 20px;
            margin-top: 40px;
        }
        @media (max-width: 1024px) {
            .care-grid {
                grid-template-columns: repeat(3, 1fr);
            }
        }
        @media (max-width: 768px) {
            .care-types-container {
                margin: 24px auto;
                padding: 0 16px;
            }
            .care-grid {
                grid-template-columns: repeat(2, 1fr);
                gap: 14px;
                margin-top: 24px;
            }
        }
        @media (max-width: 520px) {
            .care-grid {
                grid-template-columns: 1fr;
            }
        }
        .care-box {
            background: #FFFFFF;
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 24px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-height: 180px;
            transition: all 0.2s;
            cursor: pointer;
        }
        .care-box:hover {
            border-color: var(--primary-green);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(46, 125, 50, 0.08);
        }
        .care-box-header {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 12px;
        }
        .care-box-title {
            font-size: 0.95rem;
            font-weight: 700;
            color: #111827;
        }
        .care-box-desc {
            font-size: 0.8rem;
            color: var(--text-secondary);
            line-height: 1.5;
            margin-bottom: 16px;
        }
        .care-box-link {
            font-size: 0.8rem;
            font-weight: 600;
            color: var(--primary-green);
            display: inline-flex;
            align-items: center;
            gap: 4px;
            transition: gap 0.2s ease, color 0.2s ease;
        }
        .care-box:hover .care-box-link {
            gap: 8px;
            color: var(--primary-hover);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="care-types-container">
        <section class="hero-section" style="padding: 0; margin-bottom: 30px;">
            <div class="hero-content">
                <h1 style="font-size: 2.5rem; font-weight: 800; color: #164228; margin-bottom: 12px;">Care Types</h1>
                <p style="color: var(--text-secondary); font-size: 1rem; max-width: 500px;">
                    Learn essential care tips and techniques to keep your plants healthy and thriving. Click any card below to view practical guidelines.
                </p>
            </div>
            <div class="hero-image-wrap">
                <img src="image/Care.jpeg" alt="Plant Care Types" style="max-width: 440px; width: 100%; height: auto; object-fit: contain;" />
            </div>
        </section>

        <!-- 10 Care Categories -->
        <div class="care-grid">
            <div class="care-box" onclick="showCareDetail('Watering', 'Check the top 1-2 inches of potting mix with your finger before watering. Water thoroughly until excess drains out the bottom, and always empty drip saucers after 15 minutes to prevent root rot.')">
                <div>
                    <div class="care-box-header">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="#0284C7"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/></svg>
                        <div class="care-box-title">Watering</div>
                    </div>
                    <div class="care-box-desc">Learn how much and how often to water your plants.</div>
                </div>
                <span class="care-box-link">View Tip &rarr;</span>
            </div>

            <div class="care-box" onclick="showCareDetail('Light', 'Most indoor foliage thrives in bright, indirect sunlight near east- or north-facing windows. Succulents and cacti prefer 4-6 hours of direct morning light, while Snake Plants and Peace Lilies tolerate lower light.')">
                <div>
                    <div class="care-box-header">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="#D97706"><path d="M12 7c-2.76 0-5 2.24-5 5s2.24 5 5 5 5-2.24 5-5-2.24-5-5-5zM2 13h2c.55 0 1-.45 1-1s-.45-1-1-1H2c-.55 0-1 .45-1 1s.45 1 1 1zm18 0h2c.55 0 1-.45 1-1s-.45-1-1-1h-2c-.55 0-1 .45-1 1s.45 1 1 1zM11 2v2c0 .55.45 1 1 1s1-.45 1-1V2c0-.55-.45-1-1-1s-1 .45-1 1zm0 18v2c0 .55.45 1 1 1s1-.45 1-1v-2c0-.55-.45-1-1-1s-1 .45-1 1z"/></svg>
                        <div class="care-box-title">Light</div>
                    </div>
                    <div class="care-box-desc">Find out the right light conditions for plants.</div>
                </div>
                <span class="care-box-link">View Tip &rarr;</span>
            </div>

            <div class="care-box" onclick="showCareDetail('Soil & Fertilizer', 'Use well-draining potting mix enriched with coco coir or perlite. Feed indoor plants once a month during spring and summer using balanced diluted liquid fertilizer.')">
                <div>
                    <div class="care-box-header">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="#16A34A"><path d="M12 2C8 6 4 10 4 15a8 8 0 0 0 16 0c0-5-4-9-8-13z"/></svg>
                        <div class="care-box-title">Soil &amp; Fertilizer</div>
                    </div>
                    <div class="care-box-desc">Best soil types and nutrition to nourish your plants.</div>
                </div>
                <span class="care-box-link">View Tip &rarr;</span>
            </div>

            <div class="care-box" onclick="showCareDetail('Pruning', 'Trim yellow, dead, or leggy stems cleanly just above a leaf node using sterilized shears. Pruning stimulates fuller branching and keeps airflow healthy.')">
                <div>
                    <div class="care-box-header">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="#0D9488"><path d="M9.64 7.64c.23-.5.36-1.05.36-1.64 0-2.21-1.79-4-4-4S2 3.79 2 6s1.79 4 4 4c.59 0 1.14-.13 1.64-.36L10 12l-2.36 2.36C7.14 14.13 6.59 14 6 14c-2.21 0-4 1.79-4 4s1.79 4 4 4 4-1.79 4-4c0-.59-.13-1.14-.36-1.64L12 14l7 7h3v-1L9.64 7.64z"/></svg>
                        <div class="care-box-title">Pruning</div>
                    </div>
                    <div class="care-box-desc">Tips for pruning and maintaining plant growth.</div>
                </div>
                <span class="care-box-link">View Tip &rarr;</span>
            </div>

            <div class="care-box" onclick="showCareDetail('Pest Control', 'Inspect leaf undersides weekly for spider mites, aphids, or mealybugs. Wipe foliage gently and spray a diluted cold-pressed neem oil solution at dusk if pests are spotted.')">
                <div>
                    <div class="care-box-header">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="#DC2626"><path d="M19 8l-1.8 1.8C16.5 9.3 15.8 9 15 9V7h1V5h-1.2C14.4 3.8 13.3 3 12 3s-2.4.8-2.8 2H8v2h1v2c-.8 0-1.5.3-2.2.8L5 8 3.6 9.4 5.2 11C5.1 11.3 5 11.7 5 12s.1.7.2 1L3.6 14.6 5 16l1.8-1.8c.4.3.9.6 1.4.8l-1.2 2.4 1.8.9 1.1-2.2c.4.1.7.1 1.1.1s.7 0 1.1-.1l1.1 2.2 1.8-.9-1.2-2.4c.5-.2 1-.5 1.4-.8l1.8 1.8 1.4-1.4-1.6-1.6c.1-.3.2-.7.2-1s-.1-.7-.2-1l1.6-1.6L19 8z"/></svg>
                        <div class="care-box-title">Pest Control</div>
                    </div>
                    <div class="care-box-desc">Identify pests and keep your plants safe.</div>
                </div>
                <span class="care-box-link">View Tip &rarr;</span>
            </div>

            <div class="care-box" onclick="showCareDetail('Temperature', 'Most indoor tropical plants prefer stable temperatures between 18°C and 27°C. Keep pots away from sudden cold drafts, AC vents, and direct radiator heat.')">
                <div>
                    <div class="care-box-header">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="#EA580C"><path d="M15 13V5c0-1.66-1.34-3-3-3S9 3.34 9 5v8c-1.21.91-2 2.37-2 4 0 2.76 2.24 5 5 5s5-2.24 5-5c0-1.63-.79-3.09-2-4zm-4-8c0-.55.45-1 1-1s1 .45 1 1h-1v1h1v2h-1v1h1v2h-2V5z"/></svg>
                        <div class="care-box-title">Temperature</div>
                    </div>
                    <div class="care-box-desc">Ideal temperature range for different plants.</div>
                </div>
                <span class="care-box-link">View Tip &rarr;</span>
            </div>

            <div class="care-box" onclick="showCareDetail('Humidity', 'Tropical varieties like Boston Fern and Calathea thrive in 50-60% humidity. Group plants together or place pots over a pebble tray filled with water.')">
                <div>
                    <div class="care-box-header">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="#0284C7"><path d="M19.35 10.04C18.67 6.59 15.64 4 12 4 9.11 4 6.6 5.64 5.35 8.04 2.34 8.36 0 10.91 0 14c0 3.31 2.69 6 6 6h13c2.76 0 5-2.24 5-5 0-2.64-2.05-4.78-4.65-4.96z"/></svg>
                        <div class="care-box-title">Humidity</div>
                    </div>
                    <div class="care-box-desc">Understand humidity needs for healthy plants.</div>
                </div>
                <span class="care-box-link">View Tip &rarr;</span>
            </div>

            <div class="care-box" onclick="showCareDetail('Repotting', 'Repot every 12-18 months or when roots peek out of drainage holes. Select a pot 1-2 inches wider in diameter with drainage holes and fresh potting mix.')">
                <div>
                    <div class="care-box-header">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="#92400E"><path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-2 10h-4v4h-2v-4H7v-2h4V7h2v4h4v2z"/></svg>
                        <div class="care-box-title">Repotting</div>
                    </div>
                    <div class="care-box-desc">When and how to repot your plants correctly.</div>
                </div>
                <span class="care-box-link">View Tip &rarr;</span>
            </div>

            <div class="care-box" onclick="showCareDetail('Propagation', 'Multiply Pothos, Money Plants, and Spider Plants easily by rooting healthy stem cuttings with at least one node in clean room-temperature water.')">
                <div>
                    <div class="care-box-header">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="#16A34A"><path d="M17 12c-2.76 0-5 2.24-5 5s2.24 5 5 5 5-2.24 5-5-2.24-5-5-5zm-5-8c-2.76 0-5 2.24-5 5s2.24 5 5 5 5-2.24 5-5-2.24-5-5-5z"/></svg>
                        <div class="care-box-title">Propagation</div>
                    </div>
                    <div class="care-box-desc">Different methods to propagate plants.</div>
                </div>
                <span class="care-box-link">View Tip &rarr;</span>
            </div>

            <div class="care-box" onclick="showCareDetail('Bloom Care', 'Encourage vibrant flowers on Peace Lilies and flowering shrubs with bright indirect light, deadheading spent blooms, and phosphorus-balanced nutrition.')">
                <div>
                    <div class="care-box-header">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="#EC4899"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 17.93c-3.95-.49-7-3.85-7-7.93 0-.62.08-1.21.21-1.79L9 15v1c0 1.1.9 2 2 2v1.93zm6.9-2.54c-.26-.81-1-1.39-1.9-1.39h-1v-3c0-.55-.45-1-1-1H8v-2h2c.55 0 1-.45 1-1V7h2c1.1 0 2-.9 2-2v-.41c2.93 1.19 5 4.06 5 7.41 0 2.08-.8 3.97-2.1 5.39z"/></svg>
                        <div class="care-box-title">Bloom Care</div>
                    </div>
                    <div class="care-box-desc">Tips to help your plants bloom beautifully.</div>
                </div>
                <span class="care-box-link">View Tip &rarr;</span>
            </div>
        </div>
    </div>

    <!-- Care Tip Modal -->
    <div id="careModal" class="modal-backdrop" style="display:none;" onclick="if(event.target===this) closeCareDetail()">
        <div class="modal-card" style="text-align:left;">
            <h3 id="careModalTitle" style="font-size:1.25rem; font-weight:700; color:#111827; margin-bottom:10px;"></h3>
            <p id="careModalBody" style="font-size:0.92rem; color:#4B5563; line-height:1.65; margin-bottom:22px;"></p>
            <div style="display:flex; gap:10px; justify-content:flex-end; flex-wrap:wrap;">
                <a href="Register.aspx" class="btn-primary" style="padding:8px 18px; font-size:0.85rem;">Track My Plants</a>
                <button type="button" class="btn-outline" style="padding:8px 18px; font-size:0.85rem;" onclick="closeCareDetail()">Close</button>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function showCareDetail(title, text) {
            document.getElementById('careModalTitle').textContent = title;
            document.getElementById('careModalBody').textContent = text;
            document.getElementById('careModal').style.display = 'flex';
        }
        function closeCareDetail() {
            document.getElementById('careModal').style.display = 'none';
        }
    </script>
</asp:Content>
