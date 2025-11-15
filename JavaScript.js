function submitViaApi() {
    var payload = {
        Name: document.getElementById('txtName').value.trim(),
        HouseNo: document.getElementById('txtHouseNo').value.trim(),
        Email: document.getElementById('txtEmail').value.trim(),
        Phone: document.getElementById('txtPhone').value.trim(),
        Address: document.getElementById('txtAddress').value.trim(),
        Message: document.getElementById('txtMessage').value.trim()
    };

    fetch(contactApiUrl, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
    })
        .then(r => r.ok ? r.json() : r.text().then(t => Promise.reject(t)))
        .then(_ => {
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
           // ScriptManager.RegisterStartupScript(this, this.GetType(), "popup", script, true);

            // clear fields
            ['txtName', 'txtHouseNo', 'txtEmail', 'txtPhone', 'txtAddress', 'txtMessage']
                .forEach(id => document.getElementById(id).value = '');
        })
        .catch(err => {
            Swal.fire({
                icon: 'error',
                title: 'Oops...',
                text: 'Something went wrong: ' + err
            });
        });

    return false; // prevent WebForms postback
}
