<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>All Surveys</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content">
                <header
                    style="margin-bottom: 2rem; display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <h1>All Surveys</h1>
                        <p style="color: var(--text-secondary);">Overview of all created surveys.</p>
                    </div>
                    <a href="/admin/dashboard" class="btn btn-outline">Back to Dashboard</a>
                </header>

                <div class="glass" style="padding: 2rem;">
                    <table>
                        <tr>
                            <th>Title</th>
                            <th>Description</th>
                            <th>Status</th>
                            <th>Access</th>
                        </tr>
                        <c:forEach var="s" items="${surveys}">
                            <tr>
                                <td style="font-weight: 500;">${s.title}</td>
                                <td style="color: var(--text-secondary); font-size: 0.9rem;">${s.description}</td>
                                <td>
                                    <c:if test="${s.status == 'DRAFT'}"><span class="badge"
                                            style="background: rgba(129,140,248,0.2); color: var(--secondary-color);">${s.status}</span>
                                    </c:if>
                                    <c:if test="${s.status == 'PUBLISHED'}"><span
                                            class="badge badge-active">${s.status}</span></c:if>
                                    <c:if test="${s.status == 'CLOSED'}"><span
                                            class="badge badge-rejected">${s.status}</span></c:if>
                                </td>
                                <td><span class="badge"
                                        style="background: rgba(255,255,255,0.1); color: var(--text-primary);">${s.accessType}</span>
                                </td>
                            </tr>
                        </c:forEach>
                    </table>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>