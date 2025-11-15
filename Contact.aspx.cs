using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using House_Rental;
using House_Rental.Models;




namespace House_Rental
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadContacts();
            }
        }

        private void LoadContacts()
        {
            //string connStr = ConfigurationManager.ConnectionStrings["myConnection"].ConnectionString;

            //using (SqlConnection con = new SqlConnection(connStr))
            //{
            //    string query = "SELECT * FROM ContactQueries ORDER BY CreatedDate DESC";
            //    using (SqlCommand cmd = new SqlCommand(query, con))
            //    {
            //        SqlDataAdapter da = new SqlDataAdapter(cmd);
            //        DataTable dt = new DataTable();
            //        da.Fill(dt);

            //        gvContacts.DataSource = dt;
            //        gvContacts.DataBind();
            //    }
            //}

        }

        protected void btnSubmit_click(object sender, EventArgs e)
        {
            // api code is here

            


            // end here
            string name = txtName.Text.Trim();
            string houseNo = txtHouseNo.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string address = txtAddress.Text.Trim();
            string message = txtMessage.Text.Trim();

            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["myConnection"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "INSERT INTO ContactQueries (Name, HouseNo, Email, Phone, Address, Message) " +
                                   "VALUES (@Name, @HouseNo, @Email, @Phone, @Address, @Message)";
                    var model = new ContactModel
                    {
                        Name = txtName.Text,           // assuming you have txtName input
                        Email = txtEmail.Text,         // assuming you have txtEmail input
                        Message = txtMessage.Text      // assuming you have txtMessage input
                    };
                    EmailService.Send(
        model.Email,
        "Thanks - we received your message",
        "<p>Dear " + model.Name + ",<br/>Thank you for contacting us. We will get back to you soon.</p>");
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Name", name);
                        cmd.Parameters.AddWithValue("@HouseNo", houseNo);
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@Phone", phone);
                        cmd.Parameters.AddWithValue("@Address", address);
                        cmd.Parameters.AddWithValue("@Message", message);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblStatus.Text = "✅ Thank you! Your message has been saved.";
                lblStatus.ForeColor = System.Drawing.Color.Green;

                // Clear fields
                txtName.Text = "";
                txtHouseNo.Text = "";
                txtEmail.Text = "";
                txtPhone.Text = "";
                txtAddress.Text = "";
                txtMessage.Text = "";
            }
            catch (Exception ex)
            {
                lblStatus.Text = "❌ Error: " + ex.Message;
                lblStatus.ForeColor = System.Drawing.Color.Red;
            }
            string script = @"
        Swal.fire({
            title: '🎉 Thank You!',
            html: '<b>Your response has been received.</b><br> Our team will contact you soon.',
            icon: 'success',
            confirmButtonText: 'OK',
            confirmButtonColor: '#28a745',
            backdrop: `
                rgba(0,0,123,0.4)
                url('https://media.giphy.com/media/26ufnwz3wDUli7GU0/giphy.gif')
                left top
                no-repeat
            `,
            showClass: {
                popup: 'animate__animated animate__fadeInDown'
            },
            hideClass: {
                popup: 'animate__animated animate__fadeOutUp'
            }
        });
    ";
            // Create model from form fields
           

            ScriptManager.RegisterStartupScript(this, this.GetType(), "popup", script, true);
            
        }
    }
}