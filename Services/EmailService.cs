using System;
using System.Configuration;
using System.Net;
using System.Net.Mail;
using House_Rental;

namespace House_Rental
{
    public class EmailService
    {
        public static void Send(string toEmail, string subject, string htmlBody)
        {
            var host = ConfigurationManager.AppSettings["SmtpHost"];
            var port = int.Parse(ConfigurationManager.AppSettings["SmtpPort"] ?? "587");
            var enableSsl = bool.Parse(ConfigurationManager.AppSettings["SmtpSsl"] ?? "true");
            var fromEmail = ConfigurationManager.AppSettings["SmtpFrom"];
            var fromName = ConfigurationManager.AppSettings["SmtpFromName"] ?? fromEmail;
            var user = ConfigurationManager.AppSettings["SmtpUser"];
            var pass = ConfigurationManager.AppSettings["SmtpPass"];

            using (var msg = new MailMessage())
            {
                msg.From = new MailAddress("mdarifnaj008@gmail.com", " Md Arif NAJ ");
                msg.To.Add(toEmail);
                msg.Subject = subject;
                msg.Body = htmlBody;
                msg.IsBodyHtml = true;

                using (var smtp = new SmtpClient("smtp.gmail.com", 587))
                {
                    smtp.EnableSsl = true;
                    smtp.UseDefaultCredentials = false;
                    smtp.Credentials = new NetworkCredential("mdarifnaj008@gmail.com", "zyme qqgt zfgz zldr");
                    smtp.Send(msg);
                }
            }

        }
    }
    }
