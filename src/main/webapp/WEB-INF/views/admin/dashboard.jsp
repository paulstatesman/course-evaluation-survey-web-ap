<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Admin Dashboard</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content">
                <header style="margin-bottom: 2rem;">
                    <h1>Admin Dashboard</h1>
                    <p style="color: var(--text-secondary);">Manage courses, teachers, and surveys from one place.</p>
                </header>

                <div class="stats-grid">
                    <div class="glass glass-interactive stat-card">
                        <span class="stat-value" style="color: var(--primary-color);">${teachers.size()}</span>
                        <span class="stat-label">Teachers</span>
                    </div>
                    <div class="glass glass-interactive stat-card">
                        <span class="stat-value" style="color: var(--secondary-color);">${courses.size()}</span>
                        <span class="stat-label">Courses</span>
                    </div>
                    <div class="glass glass-interactive stat-card">
                        <span class="stat-value" style="color: var(--accent-color);">${surveys.size()}</span>
                        <span class="stat-label">Surveys</span>
                    </div>
                    <div class="glass glass-interactive stat-card">
                        <span class="stat-value" style="color: #fff;">${users.size()}</span>
                        <span class="stat-label">Total Users</span>
                    </div>
                </div>

                <div class="nav-btns" style="margin-bottom: 3rem; display: flex; gap: 1rem; flex-wrap: wrap;">
                    <a href="/admin/courses" class="btn btn-primary">Manage Courses</a>
                    <a href="/admin/teachers" class="btn btn-outline">Manage Teachers</a>
                    <a href="/admin/assignments" class="btn btn-outline">Teacher Assignments</a>
                    <a href="/admin/users" class="btn btn-outline">Manage Users</a>
                    <a href="/admin/surveys" class="btn btn-outline">View Surveys</a>
                </div>

                <div class="glass" style="padding: 2rem;">
                    <h3>Pending Teacher Approvals</h3>
                    <table>
                        <tr>
                            <th>Username</th>
                            <th>Email</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                        <c:forEach var="t" items="${teachers}">
                            <c:if test="${t.status == 'PENDING'}">
                                <tr>
                                    <td>${t.username}</td>
                                    <td>${t.email}</td>
                                    <td><span class="badge badge-pending">${t.status}</span></td>
                                    <td>
                                        <form method="post" action="/admin/approve/${t.id}" style="display:inline;">
                                            <button class="btn btn-primary"
                                                style="padding: 0.5rem 1rem; font-size: 0.8rem;">Approve</button>
                                        </form>
                                        <form method="post" action="/admin/reject/${t.id}" style="display:inline;">
                                            <button class="btn btn-outline"
                                                style="padding: 0.5rem 1rem; font-size: 0.8rem; color: var(--accent-color); border-color: rgba(244, 114, 182, 0.2);">Reject</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>
                    </table>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>