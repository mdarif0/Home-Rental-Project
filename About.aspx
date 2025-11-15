<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="House_Rental.About" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link href="StyleSheet1.css" rel="stylesheet" type="text/css" />
   <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <title>About-Rent Home</title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="navbar">
    <div class="nav-title">Buy Or Rent Home (Furnished & Unfurnished)</div>
    <ul class="nav-links">
       <li><a href="default.aspx">Home</a></li>
        <li><a href="Features.aspx">Service</a></li>
        <li><a href="About.aspx">About</a></li>
        <li><a href="Contact.aspx">Contact</a></li>
        
    </ul>
</div>
        <%-- about section --%>
        <section id="about" style="padding: 50px; background-color:transparent;">
  <div style="max-width: 900px; margin: auto; text-align: center;">
    <h2 style="font-size: 32px; margin-bottom: 20px; font-weight: bold;">About Us</h2>
    <p style="font-size: 18px; line-height: 1.8; color: #333;">
      Welcome to <strong>Rent & Buy Homes</strong>, your trusted destination for finding 
      the perfect home to <strong>rent or buy</strong>. Whether you’re searching for a 
      cozy <strong>1-BHK</strong>, a spacious <strong>3-BHK</strong>, or a fully furnished 
      dream home, we bring you a variety of options tailored to your needs.
    </p>
    <p style="font-size: 18px; line-height: 1.8; color: #333;">
      Our mission is simple – to make the process of <strong>renting or buying a home</strong> 
      smooth, transparent, and hassle-free. With carefully selected listings and 
      verified properties, we ensure that every home you explore meets quality standards.
    </p>
    <p style="font-size: 18px; line-height: 1.8; color: #333;">
      At Rent & Buy Homes, we believe that a home is not just a place to stay – it’s where 
      memories are created. That’s why we offer both <strong>furnished and semi-furnished options</strong> 
      to match your lifestyle and budget.
    </p>
    <h3 style="margin-top: 30px; font-size: 24px; font-weight: bold;">Why Choose Us?</h3>
    <ul style="text-align: left; max-width: 700px; margin: 20px auto; font-size: 18px; line-height: 1.8; color: #333;">
      <li>✔ Wide range of <strong>rent and buy</strong> options</li>
      <li>✔ Fully-furnished and semi-furnished homes</li>
      <li>✔ Transparent and customer-friendly process</li>
      <li>✔ Verified listings to ensure trust and safety</li>
      <li>✔ Dedicated support to guide you at every step</li>
    </ul>
    <p style="font-size: 18px; line-height: 1.8; color: #333; margin-top: 20px;">
      Let us help you find a place that feels like <strong>home</strong>. Whether you’re 
      moving in for the first time or upgrading to a bigger space, we’re here to make 
      your journey easier.
    </p>
  </div>
</section>

        <%-- en here  --%>

        <%-- footer section  --%>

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
