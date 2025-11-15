<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Features.aspx.cs" ClientIDMode="Static" Inherits="House_Rental.Features" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <link href="StyleSheet1.css" rel="stylesheet" type="text/css" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="JavaScript.js"></script>
    <script type="text/javascript">
   // ASP.NET resolves this to the correct URL
   var contactApiUrl = '<%= ResolveUrl("~/api/contact/submit") %>';
    </script>
    <title></title>
</head>
<body>
   <form id="form1" runat="server">
        <div class="navbar">
    <div class="nav-title">Buy Or Rent Home (Furnished & Unfurnished)</div>
    <ul class="nav-links">
        <li><a href="default.aspx">Home</a></li>
        <li><a href="Features.aspx">Service</a></li>
        <li><a href="About.aspx">About</a></li>
        <li><a href="contact.aspx">Contact</a></li>
    </ul>
</div>

        <div class="services-header">
    <h2>Our Services</h2>
    <p>We offer a variety of services to make your renting and buying experience smooth and worry-free.</p>
            <a href="#contact-section" class="arrow-btn">Learn More <span>&rarr;</span></a>
</div>

<div class="services-container">
    <div class="service-card">
        <h3>Property Cleaning</h3>
        <p>Thorough cleaning before you move in or after you leave. Hassle-free hygiene!</p>
        <a href="#contact-section" class="arrow-btn">Learn More <span>&rarr;</span></a>
    </div>
    <div class="service-card">
        <h3>Maintenance & Repairs</h3>
        <p>From plumbing to electricals, our team handles all repair work efficiently.</p>
        <a href="#contact-section" class="arrow-btn">Learn More <span>&rarr;</span></a>
    </div>
    <div class="service-card">
        <h3>Packers & Movers</h3>
        <p>Reliable moving assistance at affordable prices. Stress-free relocation!</p>
        <a href="#contact-section" class="arrow-btn">Learn More <span>&rarr;</span></a>
    </div>
    <div class="service-card">
        <h3>Legal Help</h3>
        <p>We help you draft rent agreements and handle all legal paperwork smoothly.</p>
        <a href="#contact-section" class="arrow-btn">Learn More <span>&rarr;</span></a>
    </div>
    <div class="service-card">
        <h3>Furnishing Setup</h3>
        <p>Need your space furnished? We help set up modern, functional interiors.</p>
        <a href="#contact-section" class="arrow-btn">Learn More <span>&rarr;</span></a>
    </div>
    <div class="service-card">
        <h3>Virtual Tour</h3>
        <p>Get a 360° online walkthrough before booking. Save time and travel.</p>
        <a href="#contact-section" class="arrow-btn">Learn More <span>&rarr;</span></a>
    </div>
</div>
        <%--  from here contact section has been added--%>

         <!-- Contact Section -->
         <div id="contact-section">
            <h2>Contact Me</h2>

            <asp:Panel ID="ContactFormPanel" runat="server" CssClass="contact-form">
                <asp:TextBox ID="txtName" runat="server" Placeholder="Your Name" CssClass="input-box"></asp:TextBox>
                <asp:TextBox ID="txtHouseNo" runat="server" Placeholder="Your House Number" CssClass="input-box" TextMode="Number"></asp:TextBox>
                <asp:TextBox ID="txtEmail" runat="server" Placeholder="Your Email" CssClass="input-box" TextMode="Email"></asp:TextBox>
                <asp:TextBox ID="txtPhone" runat="server" Placeholder="Your Phone Number" CssClass="input-box" TextMode="Number"></asp:TextBox>
                <asp:TextBox ID="txtAddress" runat="server" Placeholder="Your Address" CssClass="textarea-box" TextMode="MultiLine" Rows="3"></asp:TextBox>
                <asp:TextBox ID="txtMessage" runat="server" Placeholder="Your Query" CssClass="textarea-box" TextMode="MultiLine" Rows="5"></asp:TextBox>
                <%--<asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="submit-button" OnClick="btnSubmit_click" />--%>
                <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="submit-button"
    OnClientClick="return submitViaApi();" UseSubmitBehavior="false"  />

                <asp:Label ID="lblStatus" runat="server" CssClass="status-label" ForeColor="Green" ></asp:Label>
            </asp:Panel>
        </div>



        <%-- here footer section started --%>
        <footer class="site-footer">
            <div class="footer-content">
                <p>&copy; 2025 MD ARIF. All rights reserved.</p>
                <div class="footer-links">
                    <a href="default.aspx">Home</a>
                    <a href="Features.aspx">Services</a>
                    <a href="About.aspx">About</a>
                    <a href="contact.aspx">Contact</a>
                </div>
            </div>
        </footer>
    </form>
</body>
</html>
