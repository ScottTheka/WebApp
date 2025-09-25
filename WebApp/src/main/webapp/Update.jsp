<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Profile</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="profile.jsp">MyApp</a>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header text-center">
                    <h4>Update Profile</h4>
                </div>
                <div class="card-body">
                    <form action="update" method="post">
                        <div class="mb-3">
                            <label class="form-label">Username</label>
                            <input type="text" class="form-control" name="username" 
                                   value="<%= username %>" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-control" name="email" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Password</label>
                            <input type="password" class="form-control" name="password" required>
                        </div>
                        <button type="submit" class="btn btn-primary w-100">Update</button>
                    </form>

                    <% if(request.getAttribute("message") != null) { %>
                        <div class="alert alert-info mt-3">
                            <%= request.getAttribute("message") %>
                        </div>
                    <% } %>
                </div>
            </div>
            <div class="text-center mt-3">
                <a href="profile.jsp" class="btn btn-link">? Back to Profile</a>
            </div>
        </div>
    </div>
</div>

<footer>
    <p>&copy; 2025 MyApp</p>
</footer>

</body>
</html>
