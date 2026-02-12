<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Contact Management</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="container mt-4">

<h2 class="text-center mb-4">📒 Contact Management System</h2>

<!-- MESSAGE -->
<div id="msg" class="alert alert-success d-none"></div>

<!-- FORM -->
<div class="card p-3 mb-4">
    <input type="hidden" id="id">

    <label>Name</label>
    <input type="text" id="name" class="form-control mb-2" required>

    <label>Phone</label>
    <input type="text" id="phone" class="form-control mb-2" required>

    <label>Email</label>
    <input type="email" id="email" class="form-control mb-3" required>

    <button class="btn btn-primary" onclick="saveContact()">Save</button>
</div>

<!-- SEARCH -->
<input type="text" class="form-control mb-3" placeholder="🔍 Search contacts..." onkeyup="search(this.value)">

<!-- TABLE -->
<table class="table table-bordered table-striped">
    <thead class="table-dark">
        <tr>
            <th>⭐</th>
            <th>Name</th>
            <th>Phone</th>
            <th>Email</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody id="tbody"></tbody>
</table>

<script>
let contacts = [];
let editId = null;

/* LOAD CONTACTS */
function loadContacts() {
    fetch("contacts")
        .then(res => res.json())
        .then(data => {
            contacts = data;
            renderTable(data);
        });
}

/* RENDER TABLE */
function renderTable(data) {
    let rows = "";
    data.forEach(c => {
        rows += `
        <tr>
            <td onclick="toggleFavorite(${c.id})" style="cursor:pointer">
                ${c.favorite ? "⭐" : "☆"}
            </td>
            <td>${c.name}</td>
            <td>${c.phone}</td>
            <td>${c.email}</td>
            <td>
                <button class="btn btn-warning btn-sm"
                    onclick="editContact(${c.id},'${c.name}','${c.phone}','${c.email}')">
                    Edit
                </button>
                <button class="btn btn-danger btn-sm"
                    onclick="deleteContact(${c.id})">
                    Delete
                </button>
            </td>
        </tr>`;
    });
    document.getElementById("tbody").innerHTML = rows;
}

/* SAVE / UPDATE */
function saveContact() {
    const name = document.getElementById("name").value;
    const phone = document.getElementById("phone").value;
    const email = document.getElementById("email").value;

    let action = editId ? "update&id=" + editId : "insert";

    fetch("contacts?action=" + action, {
        method: "POST",
        headers: {"Content-Type":"application/x-www-form-urlencoded"},
        body: `name=${name}&phone=${phone}&email=${email}`
    })
    .then(res => res.json())
    .then(data => {
        showMsg(data.message);
        clearForm();
        loadContacts();
    });
}

/* EDIT */
function editContact(id,name,phone,email) {
    editId = id;
    document.getElementById("name").value = name;
    document.getElementById("phone").value = phone;
    document.getElementById("email").value = email;
}

/* DELETE */
function deleteContact(id) {
    fetch("contacts?action=delete&id=" + id, {method:"POST"})
        .then(() => loadContacts());
}

/* FAVORITE */
function toggleFavorite(id) {
    fetch("contacts?action=favorite&id=" + id, {method:"POST"})
        .then(() => loadContacts());
}

/* SEARCH */
function search(text) {
    const filtered = contacts.filter(c =>
        c.name.toLowerCase().includes(text.toLowerCase()) ||
        c.phone.includes(text) ||
        c.email.toLowerCase().includes(text.toLowerCase())
    );
    renderTable(filtered);
}

/* UTIL */
function clearForm() {
    editId = null;
    document.getElementById("name").value = "";
    document.getElementById("phone").value = "";
    document.getElementById("email").value = "";
}

function showMsg(text) {
    const msg = document.getElementById("msg");
    msg.innerText = text;
    msg.classList.remove("d-none");
    setTimeout(() => msg.classList.add("d-none"), 3000);
}

loadContacts();
</script>

</body>
</html>
