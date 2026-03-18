<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Register</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content" style="max-width: 500px; margin: 4rem auto;">
                <div class="glass" style="padding: 3rem;">
                    <h2 style="text-align: center; margin-bottom: 2rem;">Create an Account</h2>
                    <c:if test="${not empty error}">
                        <div
                            style="background: rgba(239, 68, 68, 0.2); color: #ef4444; padding: 1rem; border-radius: 12px; margin-bottom: 1.5rem; font-weight: 500;">
                            ${error}
                        </div>
                    </c:if>
                    <form method="post" action="/register">
                        <div class="form-group">
                            <label>Username</label>
                            <input type="text" name="username" required />
                        </div>
                        <div class="form-group">
                            <label>Email</label>
                            <input type="email" name="email" required />
                        </div>
                        <div class="form-group">
                            <label>Password</label>
                            <input type="password" name="password" required />
                        </div>
                        <div class="form-group" style="margin-bottom: 2rem;">
                            <label>Role</label>
                            <select name="role">
                                <option value="RESPONDENT">Student / Respondent</option>
                                <option value="TEACHER">Teacher (requires approval)</option>
                                <option value="INITIATOR">Survey Initiator</option>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-primary" style="width: 100%;">Create Account</button>
                        <p
                            style="background: rgba(245, 158, 11, 0.1); color: #f59e0b; padding: 1rem; border-radius: 12px; font-size: 0.85rem; margin-top: 1.5rem; font-weight: 500;">
                            Teachers must wait for administrator approval before logging in.
                        </p>
                    </form>
                    <div style="text-align: center; margin-top: 2rem;">
                        <a href="/login"
                            style="color: var(--primary-color); text-decoration: none; font-weight: 500;">Already have
                            an account? Login here</a>
                    </div>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>