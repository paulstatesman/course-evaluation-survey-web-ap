<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Edit Survey</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content" style="max-width: 800px; margin: 0 auto;">
                <header style="margin-bottom: 2rem;">
                    <h1>Edit Survey</h1>
                    <p style="color: var(--text-secondary);">Update the survey details and status.</p>
                </header>
                <div class="glass" style="padding: 2.5rem;">
                    <form method="post" action="/initiator/surveys/${survey.id}/edit">
                        <div class="form-group">
                            <label>Title</label>
                            <input type="text" name="title" value="${survey.title}" required />
                        </div>
                        <div class="form-group">
                            <label>Description</label>
                            <textarea name="description" rows="3">${survey.description}</textarea>
                        </div>
                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-bottom: 1.5rem;">
                            <div class="form-group" style="margin-bottom: 0;">
                                <label>Course</label>
                                <select name="courseId">
                                    <c:forEach var="c" items="${courses}">
                                        <option value="${c.id}" ${c.id==survey.courseId ? 'selected' : '' }>${c.code} -
                                            ${c.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="form-group" style="margin-bottom: 0;">
                                <label>Access Type</label>
                                <select name="accessType">
                                    <option value="AUTHENTICATED" ${survey.accessType=='AUTHENTICATED' ? 'selected' : ''
                                        }>Authenticated Only</option>
                                    <option value="GUEST" ${survey.accessType=='GUEST' ? 'selected' : '' }>Allow Guest
                                    </option>
                                </select>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Status</label>
                            <select name="status">
                                <option value="DRAFT" ${survey.status=='DRAFT' ? 'selected' : '' }>Draft</option>
                                <option value="PUBLISHED" ${survey.status=='PUBLISHED' ? 'selected' : '' }>Published
                                </option>
                                <option value="CLOSED" ${survey.status=='CLOSED' ? 'selected' : '' }>Closed</option>
                            </select>
                        </div>
                        <div style="display: flex; gap: 1rem; margin-top: 2rem;">
                            <button type="submit" class="btn btn-primary">Save Changes</button>
                            <a href="/initiator/dashboard" class="btn btn-outline">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>