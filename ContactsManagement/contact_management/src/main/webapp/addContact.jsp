<form action="ContactServlet" method="post">
    Name: <input type="text" name="name" id="name" required><br><br>
    Phone: <input type="text" name="phone" id="phone"required><br><br>
    Email: <input type="email" name="email" id="mail"required><br><br>

    <input type="submit" value="Save">
</form>

<br>

<!-- ✅ Success Message -->
<%
    String msg = (String) request.getAttribute("message");
    String err = (String) request.getAttribute("error");

    if (msg != null) {
%>
        <p style="color: green;"><%= msg %></p>
<%
    }
    if (err != null) {
%>
        <p style="color: red;"><%= err %></p>
<%
    }
%>
