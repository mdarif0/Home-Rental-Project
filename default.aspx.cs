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
    public partial class Home : System.Web.UI.Page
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

        protected void btnsubmit_click(object sender, EventArgs e)
        {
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

            ScriptManager.RegisterStartupScript(this, this.GetType(), "popup",
       "Swal.fire('Success!','Thanks for your response, our team will contact you soon.','success');", true);
        }


    }
}