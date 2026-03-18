<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <link rel="stylesheet" href="<c:url value='/resources/css/style.css'/>">
    <nav class="glass glass-nav">
        <a href="/" class="nav-brand">Course Evaluation System</a>
        <div>
            <c:if test="${not empty sessionScope.loggedUser}">
                <span style="color:var(--text-secondary);margin-right:20px;">
                    ${sessionScope.loggedUser.username}
                    <span class="badge badge-active"
                        style="margin-left:5px; vertical-align: middle;">${sessionScope.loggedUser.role}</span>
                </span>
                <a href="/logout" class="btn btn-outline"
                    style="padding: 0.4rem 1rem; font-size: 0.9rem; color: var(--accent-color); border-color: rgba(244, 114, 182, 0.2);">Logout</a>
            </c:if>
            <c:if test="${empty sessionScope.loggedUser}">
                <a href="/login" class="nav-link">Login</a>
                <a href="/register" class="btn btn-primary"
                    style="margin-left: 1rem; padding: 0.5rem 1.2rem;">Register</a>
            </c:if>
        </div>
    </nav>
    <div class="main-content-wrapper">