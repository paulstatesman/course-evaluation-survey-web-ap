<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Users</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content">
                <header
                    style="margin-bottom: 2rem; display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <h1>Manage Users</h1>
                        <p style="color: var(--text-secondary);">Overview of all system users.</p>
                    </div>
                    <a href="/admin/dashboard" class="btn btn-outline">Back to Dashboard</a>
                </header>

                <div class="glass" style="padding: 2rem;">
                    <table>
                        <tr>
                            <th>ID</th>
                            <th>Username</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                        <c:forEach var="u" items="${users}">
                            <tr>
                                <td>${u.id}</td>
                                <td style="font-weight: 500;">${u.username}</td>
                                <td>${u.email}</td>
                                <td><span class="badge"
                                        style="background: rgba(255,255,255,0.1); color: var(--text-primary);">${u.role}</span>
                                </td>
                                <td>
                                    <c:if test="${u.status == 'ACTIVE'}"><span
                                            class="badge badge-active">${u.status}</span></c:if>
                                    <c:if test="${u.status != 'ACTIVE'}"><span
                                            class="badge badge-pending">${u.status}</span></c:if>
                                </td>
                                <td>
                                    <c:if test="${u.role != 'ADMIN'}">
                                        <form method="post" action="/admin/users/delete/${u.id}" style="display:inline;"
                                            onsubmit="return confirm('Delete this user?');">
                                            <button class="btn btn-outline"
                                                style="padding: 0.4rem 0.8rem; font-size: 0.8rem; color: var(--accent-color); border-color: rgba(244, 114, 182, 0.2);">Delete</button>
                                        </form>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </table>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>