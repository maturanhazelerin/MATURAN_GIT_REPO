<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="WebPortal.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    About Us
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>About Barangay Pulo</h1>
    </div>

    <!-- dito nakalagay yung description about sa barangay -->
    <div class="about-section">
        <div class="about-content">
            <p>Welcome to the official website of Barangay Pulo. We are committed to providing efficient and transparent services to our constituents through our web-based document and transaction management system. Our barangay aims to bring government services closer to the people through innovative technology solutions.</p>
        </div>
    </div>

    <!-- eto yung section para sa mga barangay officials -->
    <div class="officials-section">
        <div class="section-header">
            <h2>Officers of the Day</h2>
            <p class="section-subhead">Your Public Servants</p>
        </div>

        <!-- eto yung card ni Kapitan -->
        <div class="kapitan-wrapper">
            <div class="kapitan-card">
                <div class="kapitan-badge">Punong Barangay</div>
                <h3>Kap. Armando H. Amoranto</h3>
                <p class="kapitan-title">Sangguniang Barangay ng Pulo</p>
            </div>
        </div>

        <!-- eto naman yung grid sa mga kagawad -->
        <div class="officials-grid">
            <div class="official-card">
                <div class="official-day">Monday</div>
                <h3>Jerico P. Amoranto</h3>
                <p class="official-committee">Public Works</p>
            </div>

            <div class="official-card">
                <div class="official-day">Tuesday</div>
                <h3>Onofre N. Ocumen</h3>
                <p class="official-committee">Peace and Order</p>
            </div>

            <div class="official-card">
                <div class="official-day">Wednesday</div>
                <h3>Marciano M. Caparas</h3>
                <p class="official-committee">Education</p>
            </div>

            <div class="official-card">
                <div class="official-day">Thursday</div>
                <h3>Michael L. Epino</h3>
                <p class="official-committee">Agriculture and Environment</p>
            </div>

            <div class="official-card">
                <div class="official-day">Friday</div>
                <h3>Nestor M. Lopez</h3>
                <p class="official-committee">Health</p>
            </div>

            <div class="official-card">
                <div class="official-day">Saturday</div>
                <h3>Yuki Buyo</h3>
                <p class="official-committee">Appropriation</p>
            </div>

            <div class="official-card">
                <div class="official-day">Sunday</div>
                <h3>Minerva O. Mampolino</h3>
                <p class="official-committee">Women and Family</p>
            </div>
        </div>
    </div>

    <!-- eto yung information about sa barangay hall then contact details at schedule -->
    <div class="info-section">
        <div class="section-header">
            <h2>Barangay Hall Information</h2>
            <p class="section-subhead">Contact and Schedule</p>
        </div>

        <div class="info-grid">
            <!-- eto yung sa office hours card -->
            <div class="info-card">
                <h3>Office Hours</h3>
                <ul class="info-list">
                    <li><span>Monday - Friday</span> 8:00 AM - 5:00 PM</li>
                    <li><span>Saturday</span> 8:00 AM - 12:00 PM</li>
                    <li><span>Sunday</span> Closed</li>
                    <li class="holiday">Closed on Holidays</li>
                </ul>
            </div>

            <div class="info-card">
                <h3>Contact Directory</h3>
                <ul class="info-list">
                    <li><span>Barangay Hall</span> 0922 677 8008</li>
                    <li><span>Alternate</span> 0948 722 7121</li>
                    <li><span>CDRRMO/Rescue</span> (049) 508 1159</li>
                    <li><span>Emergency</span> 0966 690 7561</li>
                    <li><span>Hotline</span> 0995 672 8959</li>
                </ul>
            </div>
        </div>
    </div>

    <style>
        /* eto yung design ng header */
        .page-header {
            margin: 100px auto 20px;
            text-align: center;
            position: relative;
        }

        .page-header h1 {
            color: #0a1f44;
            font-size: 48px;
            font-weight: 600;
            letter-spacing: 1px;
            margin-bottom: 8px;
            position: relative;
            display: inline-block;
        }

        .page-header h1:after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 0;
            right: 0;
            width: 100%;
            height: 3px;
            background: #b22222;
        }

        /* design sa about */
        .about-section {
            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
            border-radius: 12px;
            width: 70%;
            margin: 40px auto;
            padding: 40px 50px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
            border: 1px solid #e2e8f0;
        }

        .about-content p {
            color: #2d3748;
            font-size: 18px;
            line-height: 1.8;
            text-align: justify;
            margin: 0;
        }

        /* design sa mga section headers */
        .section-header {
            text-align: center;
            margin-bottom: 35px;
        }

        .section-header h2 {
            color: #0a1f44;
            font-size: 36px;
            font-weight: 500;
            margin: 5px 0;
        }

        .section-subhead {
            color: #718096;
            font-size: 16px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* design ni Kapitan */
        .kapitan-wrapper {
            display: flex;
            justify-content: center;
            margin-bottom: 40px;
        }

        .kapitan-card {
            background: linear-gradient(135deg, #ffffff 0%, #fafafa 100%);
            border-radius: 16px;
            padding: 35px 45px;
            text-align: center;
            position: relative;
            width: 500px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 15px 30px rgba(178,34,34,0.05);
        }

        .kapitan-badge {
            background: #b22222;
            color: white;
            display: inline-block;
            padding: 8px 20px;
            border-radius: 25px;
            font-size: 15px;
            font-weight: 500;
            letter-spacing: 0.5px;
            margin-bottom: 15px;
        }

        .kapitan-card h3 {
            color: #0a1f44;
            font-size: 30px;
            font-weight: 500;
            margin: 10px 0 8px;
        }

        .kapitan-title {
            color: #4a5568;
            font-size: 18px;
            margin: 0;
        }

        /* design ng mga kagawad */
        .officials-section {
            width: 80%;
            margin: 0 auto 50px;
        }

        .officials-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 25px;
        }

        .official-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            text-align: center;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 6px rgba(0,0,0,0.02);
        }

        .official-day {
            color: #b22222;
            font-size: 15px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 12px;
        }

        .official-card h3 {
            color: #0a1f44;
            font-size: 22px;
            font-weight: 500;
            margin: 0 0 10px;
        }

        .official-committee {
            color: #4a5568;
            font-size: 16px;
            margin: 0;
        }

        .info-section {
            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
            padding: 60px 0;
            margin-top: 30px;
        }

        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 35px;
            width: 70%;
            margin: 0 auto;
        }

        .info-card {
            background: white;
            border-radius: 16px;
            padding: 35px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.03);
            border: 1px solid #e2e8f0;
        }

        .info-card h3 {
            color: #0a1f44;
            font-size: 26px;
            font-weight: 500;
            margin: 0 0 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #b22222;
            display: inline-block;
        }

        .info-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .info-list li {
            padding: 12px 0;
            border-bottom: 1px dashed #e2e8f0;
            color: #2d3748;
            font-size: 17px;
            display: flex;
            justify-content: space-between;
        }

        .info-list li:last-child {
            border-bottom: none;
        }

        .info-list li span {
            font-weight: 500;
            color: #0a1f44;
            font-size: 17px;
        }

        .holiday {
            color: #b22222 !important;
            font-weight: 500;
            justify-content: center !important;
            font-size: 17px;
        }

        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 36px;
            }

            .about-section {
                padding: 30px 25px;
            }
            
            .about-content p {
                font-size: 16px;
            }

            .about-section,
            .officials-section,
            .info-grid {
                width: 90%;
            }

            .section-header h2 {
                font-size: 28px;
            }
            
            .section-subhead {
                font-size: 14px;
            }

            .info-grid {
                grid-template-columns: 1fr;
                gap: 25px;
            }

            .kapitan-card {
                width: 100%;
                padding: 25px;
            }

            .kapitan-card h3 {
                font-size: 24px;
            }
            
            .kapitan-title {
                font-size: 16px;
            }

            .official-card h3 {
                font-size: 20px;
            }

            .info-list li {
                flex-direction: column;
                gap: 5px;
                text-align: center;
                font-size: 16px;
            }
            
            .info-list li span {
                display: block;
                font-size: 16px;
            }
            
            .info-card h3 {
                font-size: 22px;
            }
        }
    </style>
</asp:Content>