<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Assign Teachers</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content">
                <header
                    style="margin-bottom: 2rem; display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <h1>Teacher Assignments</h1>
                        <p style="color: var(--text-secondary);">Assign teachers to available courses.</p>
                    </div>
                    <a href="/admin/dashboard" class="btn btn-outline">Back to Dashboard</a>
                </header>

                <div class="glass" style="padding: 2.5rem; margin-bottom: 3rem;">
                    <h3>Assign Teacher to Course</h3>
                    <form method="post" action="/admin/assignments/add">
                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-bottom: 1.5rem;">
                            <div class="form-group" style="margin-bottom: 0;">
                                <label>Select Teacher</label>
                                <select name="teacherId" required>
                                    <option value="">-- Choose Teacher --</option>
                                    <c:forEach var="t" items="${teachers}">
                                        <c:if test="${t.status == 'ACTIVE'}">
                                            <option value="${t.id}">${t.username} (${t.email})</option>
                                        </c:if>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="form-group" style="margin-bottom: 0;">
                                <label>Select Course</label>
                                <select name="courseId" required>
                                    <option value="">-- Choose Course --</option>
                                    <c:forEach var="c" items="${courses}">
                                        <option value="${c.id}">${c.code} - ${c.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        <button class="btn btn-primary" type="submit">Assign to Course</button>
                    </form>
                </div>

                <div class="glass" style="padding: 2rem;">
                    <h3>Current Assignments</h3>
                    <table>
                        <tr>
                            <th>Teacher</th>
                            <th>Course</th>
                            <th>Action</th>
                        </tr>
                        <c:forEach var="a" items="${assignments}">
                            <tr>
                                <td style="font-weight: 500;">${a.teacherName}</td>
                                <td style="color: var(--text-secondary);">${a.courseCode} - ${a.courseName}</td>
                                <td>
                                    <form method="post" action="/admin/assignments/remove" style="display:inline;">
                                        <input type="hidden" name="teacherId" value="${a.teacher_id}" />
                                        <input type="hidden" name="courseId" value="${a.course_id}" />
                                        <button class="btn btn-outline"
                                            style="padding: 0.4rem 0.8rem; font-size: 0.8rem; color: var(--accent-color); border-color: rgba(244, 114, 182, 0.2);">Remove</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </table>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>