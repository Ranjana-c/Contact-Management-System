<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Contact Management</title>
</head>
<body>

<h2>Contact Management</h2>

<p id="msg" style="color:green;"></p>

<!-- ✅ INPUTS MUST HAVE id -->
Name: <input type="text" id="name" required><br><br>
Phone: <input type="text" id="phone" required><br><br>
Email: <input type="email" id="email" required><br><br>

<button onclick="saveContact()">Save</button>

<hr>

<table border="1">
    <thead>
        <tr>
            <th>Name</th>
            <th>Phone</th>
            <th>Email</th>
        </tr>
    </thead>
    <tbody id="contactsTableBody"></tbody>
</table>

<script>
function saveContact() {
    const name  = document.getElementById("name").value;
    const phone = document.getElementById("phone").value;
    const email = document.getElementById("email").value;

    fetch("<%=request.getContextPath()%>/contacts", {
        method: "POST",
        headers: {
            "Content-Type": "application/x-www-form-urlencoded"
        },
        body:
            "action=insert" +
            "&name=" + encodeURIComponent(name) +
            "&phone=" + encodeURIComponent(phone) +
            "&email=" + encodeURIComponent(email)
    })
    .then(res => res.json())
    .then(data => {
        document.getElementById("msg").innerText = data.message;
        loadContacts();
        clearForm();
    });
}

function loadContacts() {
    fetch("<%=request.getContextPath()%>/contacts")
        .then(res => res.json())
        .then(data => {
            let rows = "";
            data.forEach(c => {
                rows += `
                    <tr>
                        <td>${c.name}</td>
                        <td>${c.phone}</td>
                        <td>${c.email}</td>
                    </tr>`;
            });
            document.getElementById("contactsTableBody").innerHTML = rows;
        });
}

function clearForm() {
    document.getElementById("name").value = "";
    document.getElementById("phone").value = "";
    document.getElementById("email").value = "";
}

loadContacts();
</script>

</body>
</html>
