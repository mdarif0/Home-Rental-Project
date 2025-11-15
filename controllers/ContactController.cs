using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
using System.Web.Http;
using House_Rental;
using House_Rental.Models;
using System.Net;


namespace House_Rental.controllers
{
    [RoutePrefix("api/contact")]
    public class ContactController : ApiController
    {
        [HttpPost]
        [Route("submit")]
        public IHttpActionResult Submit(ContactModel model)
        {
            if (!ModelState.IsValid) return BadRequest("Invalid data.");

            // 1) Save to DB
            var cs = ConfigurationManager.ConnectionStrings["myConnection"].ConnectionString;
            using (var con = new SqlConnection(cs))
            using (var cmd = new SqlCommand(
                @"INSERT INTO ContactQueries (Name, HouseNo, Email, Phone, Address, Message)
              VALUES (@Name, @HouseNo, @Email, @Phone, @Address, @Message)", con))
            {
                cmd.Parameters.AddWithValue("@Name", (object)model.Name ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@HouseNo", (object)model.HouseNo ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Email", (object)model.Email ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Phone", (object)model.Phone ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Address", (object)model.Address ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Message", (object)model.Message ?? DBNull.Value);

                con.Open();
                cmd.ExecuteNonQuery();
            }
            // here i am updating the code off email confirmation
            try
            {
                // TODO: your DB insert (you said it’s already working)

                // ✅ Send confirmation to the user’s email
                var emailService = new EmailService();
                var body = $@"
                    <h3>Hi {WebUtility.HtmlEncode(model.Name)},</h3>
                    <p>Thanks for contacting us.We received your request for house no:-{WebUtility.HtmlEncode(model.HouseNo)},mobile no:-{WebUtility.HtmlEncode(model.Phone)}.</p>
                    <p>We’ll get back to you soon.</p>                   
                    <p><b>Your message:</b><br/>{WebUtility.HtmlEncode(model.Message)}</p>
                    <p> Regards,</b><br/> House Rental Support</p> ";

                EmailService.Send(model.Email, "Thanks for contacting us – we received your message", body);
                EmailService.Send("mdarifnaj008@gmail.com", "New contact submission", $"From: {model.Name} ({model.Email}) ({model.Address}) ({model.Phone}) ({model.Message}) ...");



                // (Optional) send a copy/notification to you:
                //emailService.Send("yourgmail@gmail.com", "New contact submission", $"From: {model.Name} ({model.Email}) ...");

                return Ok(new { success = true });
            }
            catch (Exception ex)
            {
                // Log ex
                return InternalServerError(ex);

                // thats code end here

                // 2) Send confirmation email
                //var cleanName = HttpUtility.HtmlEncode(model.Name ?? "there");
                //var cleanMsg = HttpUtility.HtmlEncode(model.Message ?? "");
                //var subject = "Thanks! We received your message";
                //var body = $@"
                //<p>Hi {cleanName},</p>
                //<p>Thanks for contacting us. We’ve received your message and will get back shortly.</p>
                //<p><b>Your message:</b><br/>{cleanMsg}</p>
                //<p>Regards,<br/>House Rental Support</p>";

                //EmailService.Send(model.Email, subject, body);

                //return Ok(new { ok = true, message = "Saved and email sent." });
            }
        }
    }
}