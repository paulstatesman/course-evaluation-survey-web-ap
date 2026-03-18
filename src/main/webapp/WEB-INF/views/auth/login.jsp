<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Login</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="glass" style="max-width: 440px; margin: 4rem auto; padding: 3rem;">
                <h2 style="text-align: center; margin-bottom: 2rem;">Welcome Back</h2>
                <c:if test="${not empty error}">
                    <div class="badge badge-rejected"
                        style="width: 100%; text-align: center; margin-bottom: 1.5rem; padding: 0.8rem;">${error}</div>
                </c:if>
                <c:if test="${not empty success}">
                    <div class="badge badge-active"
                        style="width: 100%; text-align: center; margin-bottom: 1.5rem; padding: 0.8rem;">${success}
                    </div>
                </c:if>
                <form method="post" action="/login">
                    <div class="form-group">
                        <label>Username</label>
                        <input type="text" name="username" placeholder="Enter your username" required />
                    </div>
                    <div class="form-group">
                        <label>Password</label>
                        <input type="password" name="password" placeholder="••••••••" required />
                    </div>
                    <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem;">Sign
                        In</button>
                </form>
                <div class="links" style="text-align: center; margin-top: 2rem; color: var(--text-secondary);">
                    <p>Don't have an account? <a href="/register" class="nav-link"
                            style="margin: 0; display: inline; color: var(--primary-color);">Register here</a></p>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>