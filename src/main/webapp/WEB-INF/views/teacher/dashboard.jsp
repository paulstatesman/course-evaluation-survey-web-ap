<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Teacher Dashboard</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content">
                <header style="margin-bottom: 2rem;">
                    <h1>Teacher Dashboard</h1>
                    <p style="color: var(--text-secondary);">View your assigned courses and student survey results.</p>
                </header>

                <div class="glass" style="padding: 2rem;">
                    <table>
                        <tr>
                            <th>Survey Title</th>
                            <th>Description</th>
                            <th>Status</th>
                            <th>Access</th>
                            <th>Action</th>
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
                                <td><a href="/teacher/surveys/${s.id}/results" class="btn btn-primary"
                                        style="padding: 0.4rem 0.8rem; font-size: 0.8rem;">View Results</a></td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty surveys}">
                            <tr>
                                <td colspan="5" style="text-align:center;color:var(--text-secondary);padding:30px;">No
                                    surveys available.</td>
                            </tr>
                        </c:if>
                    </table>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>