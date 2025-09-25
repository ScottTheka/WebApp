<%@ page session="true" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp?message=Session expired. Please login again.");
        return;
    }

    String username = (String) session.getAttribute("username");
    String email = (String) session.getAttribute("email");
    String role = (String) session.getAttribute("role");
    String message = (String) request.getAttribute("message");

    request.setAttribute("username", username);
    request.setAttribute("email", email);
    request.setAttribute("role", role);
    request.setAttribute("message", message);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Profile</title>
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">MyApp</a>
        <div class="ms-auto">
            <a href="logout.jsp" class="btn btn-outline-light">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header text-center">
                    <h4>Welcome, <c:out value="${username}"/>!</h4>
                </div>
                <div class="card-body">
                    <p><strong>Role:</strong> <c:out value="${role}"/></p>

                    <c:if test="${not empty message}">
                        <div class="alert alert-success text-center">
                            <c:out value="${message}"/>
                        </div>
                    </c:if>

                    <h5 class="mt-4">Update Profile</h5>
                    <form action="update" method="post">
                        <div class="mb-3">
                            <label class="form-label">Username</label>
                            <input type="text" class="form-control" name="username" 
                                   value="<c:out value='${username}'/>" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-control" name="email" 
                                   value="<c:out value='${email}'/>" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Password</label>
                            <input type="password" class="form-control" name="password" required>
                        </div>

                        <!-- Admin-specific content -->
                        <c:if test="${role == 'admin'}">
                            <div class="mb-3">
                                <p class="text-primary">You have admin privileges.</p>
                                <label class="form-label">Role</label>
                                <select class="form-select" name="role">
                                    <option value="user" ${role == 'user' ? 'selected' : ''}>User</option>
                                    <option value="admin" ${role == 'admin' ? 'selected' : ''}>Admin</option>
                                </select>
                            </div>
                        </c:if>

                        <button type="submit" class="btn btn-primary w-100">Update Profile</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<footer>
    <p>&copy; 2025 MyApp</p>
</footer>

</body>
</html>
