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
                                                <button
                                                    style="padding: 0.4rem 0.9rem; font-size: 0.8rem; font-weight: 600; background: #22c55e; color: #fff; border: none; border-radius: 8px; cursor: pointer;">Approve</button>
                                            </form>
                                            <form method="post" action="/admin/reject/${t.id}" style="display:inline;">
                                                <button
                                                    style="padding: 0.4rem 0.9rem; font-size: 0.8rem; font-weight: 600; background: #ef4444; color: #fff; border: none; border-radius: 8px; cursor: pointer;">Reject</button>
                                            </form>
                                        </div>
                                    </c:if>
                                    <c:if test="${t.status == 'ACTIVE'}">
                                        <span
                                            style="padding: 0.4rem 0.9rem; font-size: 0.8rem; font-weight: 600; background: rgba(34,197,94,0.15); color: #22c55e; border-radius: 8px; display: inline-block;">Approved</span>
                                    </c:if>
                                    <c:if test="${t.status == 'REJECTED'}">
                                        <span
                                            style="padding: 0.4rem 0.9rem; font-size: 0.8rem; font-weight: 600; background: rgba(239,68,68,0.15); color: #ef4444; border-radius: 8px; display: inline-block;">Rejected</span>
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