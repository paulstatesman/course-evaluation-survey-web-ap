<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Teachers</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content">
                <header
                    style="margin-bottom: 2rem; display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <h1>Manage Teachers</h1>
                        <p style="color: var(--text-secondary);">View and manage teacher accounts.</p>
                    </div>
                    <a href="/admin/dashboard" class="btn btn-outline">Back to Dashboard</a>
                </header>

                <div class="glass" style="padding: 2rem;">
                    <table>
                        <tr>
                            <th>Username</th>
                            <th>Email</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                        <c:forEach var="t" items="${teachers}">
                            <tr>
                                <td style="font-weight: 500;">${t.username}</td>
                                <td>${t.email}</td>
                                <td>
                                    <c:if test="${t.status == 'PENDING'}">
                                        <span class="badge badge-pending">${t.status}</span>
                                    </c:if>
                                    <c:if test="${t.status == 'ACTIVE'}">
                                        <span class="badge badge-active">${t.status}</span>
                                    </c:if>
                                    <c:if test="${t.status == 'REJECTED'}">
                                        <span class="badge badge-rejected">${t.status}</span>
                                    </c:if>
                                </td>
                                <td>
                                    <c:if test="${t.status == 'PENDING'}">
                                        <div style="display: flex; gap: 0.5rem;">
                                            <form method="post" action="/admin/approve/${t.id}" style="display:inline;">
                                                <button class="btn btn-primary"
                                                    style="padding: 0.4rem 0.8rem; font-size: 0.8rem;">Approve</button>
                                            </form>
                                            <form method="post" action="/admin/reject/${t.id}" style="display:inline;">
                                                <button class="btn btn-outline"
                                                    style="padding: 0.4rem 0.8rem; font-size: 0.8rem; color: var(--accent-color); border-color: rgba(244, 114, 182, 0.2);">Reject</button>
                                            </form>
                                        </div>
                                    </c:if>
                                    <c:if test="${t.status != 'PENDING'}">—</c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </table>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>