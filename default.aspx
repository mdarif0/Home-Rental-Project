<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="default.aspx.cs" ClientIDMode="Static" Inherits="House_Rental.Home" %>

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

    <title>Rent Home</title>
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


        <div class="container">
            <%--  first container --%>
    <div class="image-box">
    <div class="image-container">
        <img src="image/pic 1.jpg" alt="Home 1" />
    </div>
    <div class="text-container">
        <h3>RENT 1-BHK</h3>
        <p>Compact and cozy 1-BHK, designed for comfort with smart space utilization and modern interiors.</p>
        <a href="#contact-section" class="book-btn">Book Now</a>
    </div>

</div>
             <%--second container  --%>

   <div class="image-box">
    <div class="image-container">
       <img src="image/pic%202.jpg" />
    </div>
    <div class="text-container">
        <h3>RENT 2-BHK</h3>
        <p>Spacious 2-BHK with stylish interiors, perfect for small families seeking comfort and elegance.</p>
        <a href="#contact-section" class="book-btn">Book Now</a>
    </div>
</div>

             <%--third container  --%>
    <div class="image-box">
    <div class="image-container">
       <img src="image/pic%203.jpg" />
    </div>
    <div class="text-container">
        <h3>RENT 3-BHK</h3>
        <p>Premium 3-BHK offering generous space, luxury design, and a perfect blend of privacy and functionality.</p>
        <a href="#contact-section" class="book-btn">Book Now</a>
    </div>
</div>

             <%-- fourth container --%>
   <div class="image-box">
    <div class="image-container">
       <img src="image/pic%204.jpeg" />
    </div>
    <div class="text-container">
        <h3>BUY 1-BHK (FURNISHED)</h3>
        <p>Beautifully furnished 1-BHK with elegant décor, ready to move in and ideal for hassle-free living.</p>
        <a href="#contact-section" class="book-btn">Book Now</a>
    </div>
</div>

             <%-- fifth container --%>
   <div class="image-box">
    <div class="image-container">
        <img src="image/pic%205.jpg" />
    </div>
    <div class="text-container">
        <h3>BUY 2-BHK(SEMI-FURNISHED)</h3>
        <p>Well-designed 2-BHK with essential furnishings, offering flexibility to add your own personal style and comfort.</p>
        <a href="#contact-section" class="book-btn">Book Now</a>
    </div>
</div>

             <%--sixth container  --%>

            <div class="image-box">
    <div class="image-container">
       <img src="image/pic%207.jpeg" />
    </div>
    <div class="text-container">
        <h3>BUY 3-BHK(FULLY-FURNISHED)</h3>
        <p>Luxurious 3-BHK fully furnished with premium interiors, perfect for families seeking an elegant and ready-to-move-in home.</p>
        <a href="#contact-section" class="book-btn">Book Now</a>
    </div>
</div>

</div>
          <%--  services section --%>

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


        <%-- end here of services section --%>
        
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
                <%--<asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="submit-button" OnClick="btnsubmit_click" />--%>
                <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="submit-button"
    OnClientClick="return submitViaApi();" UseSubmitBehavior="false"  />

                <asp:Label ID="lblStatus" runat="server" CssClass="status-label" ForeColor="Green" ></asp:Label>
            </asp:Panel>
        </div>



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
