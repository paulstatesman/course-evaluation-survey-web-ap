<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Courses</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content">
                <header
                    style="margin-bottom: 2rem; display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <h1>Manage Courses</h1>
                        <p style="color: var(--text-secondary);">Add new courses or edit existing ones.</p>
                    </div>
                    <a href="/admin/dashboard" class="btn btn-outline">Back to Dashboard</a>
                </header>

                <div class="glass" style="padding: 2.5rem; margin-bottom: 3rem;">
                    <h3>Add New Course</h3>
                    <form method="post" action="/admin/courses/add">
                        <div style="display: grid; grid-template-columns: 1fr 2fr; gap: 1.5rem;">
                            <div class="form-group">
                                <label>Course Code</label>
                                <input type="text" name="code" placeholder="e.g. CS101" required />
                            </div>
                            <div class="form-group">
                                <label>Course Name</label>
                                <input type="text" name="name" placeholder="e.g. Intro to Computer Science" required />
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Description</label>
                            <textarea name="description" rows="3"
                                style="width: 100%; background: rgba(0,0,0,0.2); border: 1px solid var(--border-color); border-radius: 12px; color: white; padding: 1rem;"
                                placeholder="Briefly describe the course content..."></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary">Create Course</button>
                    </form>
                </div>

                <div class="glass" style="padding: 2rem;">
                    <h3>Course List</h3>
                    <table>
                        <tr>
                            <th>Code</th>
                            <th>Name</th>
                            <th>Description</th>
                            <th>Actions</th>
                        </tr>
                        <c:forEach var="c" items="${courses}">
                            <tr>
                                <td style="font-weight: 700; color: var(--primary-color);">${c.code}</td>
                                <td>${c.name}</td>
                                <td style="color: var(--text-secondary); font-size: 0.9rem;">${c.description}</td>
                                <td>
                                    <div style="display: flex; gap: 0.5rem;">
                                        <a href="/admin/courses/edit/${c.id}"
                                            style="padding: 0.4rem 0.9rem; font-size: 0.8rem; font-weight: 600; background: #3b82f6; color: #fff; border-radius: 8px; text-decoration: none; display: inline-block; line-height: 1.6;">✏
                                            Edit</a>
                                        <form method="post" action="/admin/courses/delete/${c.id}"
                                            onsubmit="return confirm('Are you sure?')" style="display:inline;">
                                            <button
                                                style="padding: 0.4rem 0.9rem; font-size: 0.8rem; font-weight: 600; background: #ef4444; color: #fff; border: none; border-radius: 8px; cursor: pointer;">🗑
                                                Delete</button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </table>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>