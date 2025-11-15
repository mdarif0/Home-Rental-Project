<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" ClientIDMode="Static" Inherits="House_Rental.WebForm1" %>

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
        <li><a href="Contact.aspx">Contact</a></li>
        
    </ul>
</div>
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

            
             <asp:Label ID="Label1" runat="server"></asp:Label>
                <asp:Label ID="lblStatus" runat="server" CssClass="status-label" ForeColor="Green" ></asp:Label>
            </asp:Panel>
        </div>
       <%--<%-- <%-- this is for grid section and i am trying  --%>
        <%--  this section is for grid and it is working also but i dont want to add or work on this function so  i commented it there
            is some code related to this in its aspx.cs file which i have to comment --%>
        <%--<h2>Submitted Contact Queries</h2>
<asp:GridView ID="gvContacts" runat="server" 
    AutoGenerateColumns="False" 
    CssClass="gridview" 
    HeaderStyle-BackColor="#007bff" 
    HeaderStyle-ForeColor="White"
    BorderColor="#ddd" BorderWidth="1px" CellPadding="8">
    <Columns>
        <asp:BoundField DataField="Id" HeaderText="ID" />
        <asp:BoundField DataField="Name" HeaderText="Name" />
        <asp:BoundField DataField="HouseNo" HeaderText="House No" />
        <asp:BoundField DataField="Email" HeaderText="Email" />
        <asp:BoundField DataField="Phone" HeaderText="Phone" />
        <asp:BoundField DataField="Address" HeaderText="Address" />
        <asp:BoundField DataField="Message" HeaderText="Message" />
        <asp:BoundField DataField="CreatedDate" HeaderText="Submitted On" />

    </Columns>
</asp:GridView>


        <%--end of the grid section --%>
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
