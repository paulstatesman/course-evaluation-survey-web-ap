<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Create Survey</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content" style="max-width: 800px; margin: 0 auto;">
                <header style="margin-bottom: 2rem;">
                    <h1>Create New Survey</h1>
                    <p style="color: var(--text-secondary);">Fill out the details below to create a new survey.</p>
                </header>

                <div class="glass" style="padding: 2.5rem;">
                    <form method="post" action="/initiator/surveys/create">
                        <div class="form-group">
                            <label>Survey Title *</label>
                            <input type="text" name="title" required placeholder="e.g., Midterm Evaluation" />
                        </div>
                        <div class="form-group">
                            <label>Description</label>
                            <textarea name="description" rows="3"
                                placeholder="Additional details about the survey"></textarea>
                        </div>
                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-bottom: 1.5rem;">
                            <div class="form-group" style="margin-bottom: 0;">
                                <label>Course *</label>
                                <select name="courseId" required>
                                    <option value="">-- Select Course --</option>
                                    <c:forEach var="c" items="${courses}">
                                        <option value="${c.id}">${c.code} - ${c.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="form-group" style="margin-bottom: 0;">
                                <label>Access Type *</label>
                                <select name="accessType">
                                    <option value="AUTHENTICATED">Authenticated Users Only</option>
                                    <option value="GUEST">Allow Guest (Email required)</option>
                                </select>
                            </div>
                        </div>
                        <div style="display: flex; gap: 1rem; margin-top: 2rem;">
                            <button type="submit" class="btn btn-primary">Create Survey</button>
                            <a href="/initiator/dashboard" class="btn btn-outline">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>