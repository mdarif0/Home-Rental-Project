using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.ComponentModel.DataAnnotations;

namespace House_Rental.Models
{
    public class ContactModel
    {
        [Required, StringLength(100)]
        public string Name { get; set; }

        [StringLength(50)]
        public string HouseNo { get; set; }

        [Required, EmailAddress, StringLength(100)]
        public string Email { get; set; }

        [StringLength(20)]
        public string Phone { get; set; }

        [StringLength(255)]
        public string Address { get; set; }

        public string Message { get; set; }
    }
}