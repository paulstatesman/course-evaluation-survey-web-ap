<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Initiator Dashboard</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content">
                <header
                    style="margin-bottom: 2rem; display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <h1>My Surveys</h1>
                        <p style="color: var(--text-secondary);">Manage and create course evaluation surveys.</p>
                    </div>
                    <a href="/initiator/surveys/create" class="btn btn-primary">+ Create New Survey</a>
                </header>
                <div class="glass" style="padding: 2rem;">
                    <table>
                        <tr>
                            <th>Title</th>
                            <th>Description</th>
                            <th>Status</th>
                            <th>Access</th>
                            <th>Actions</th>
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
                                <td>
                                    <div style="display: flex; gap: 0.5rem; flex-wrap: wrap;">
                                        <a href="/initiator/surveys/${s.id}/questions" class="btn btn-outline"
                                            style="padding: 0.4rem 0.8rem; font-size: 0.8rem;">Questions</a>
                                        <a href="/initiator/surveys/${s.id}/edit" class="btn btn-outline"
                                            style="padding: 0.4rem 0.8rem; font-size: 0.8rem; color: var(--primary-color); border-color: rgba(56, 189, 248, 0.2);">Edit</a>
                                        <c:if test="${s.status == 'DRAFT'}">
                                            <form method="post" action="/initiator/surveys/${s.id}/publish"
                                                style="display:inline;">
                                                <button class="btn btn-primary"
                                                    style="padding: 0.4rem 0.8rem; font-size: 0.8rem;">Publish</button>
                                            </form>
                                        </c:if>
                                        <c:if test="${s.status == 'PUBLISHED'}">
                                            <form method="post" action="/initiator/surveys/${s.id}/close"
                                                style="display:inline;">
                                                <button class="btn btn-outline"
                                                    style="padding: 0.4rem 0.8rem; font-size: 0.8rem; color: var(--secondary-color); border-color: rgba(129, 140, 248, 0.2);">Close</button>
                                            </form>
                                        </c:if>
                                        <a href="/initiator/surveys/${s.id}/results" class="btn btn-outline"
                                            style="padding: 0.4rem 0.8rem; font-size: 0.8rem; color: var(--secondary-color); border-color: rgba(129, 140, 248, 0.2);">Results</a>
                                        <form method="post" action="/initiator/surveys/delete/${s.id}"
                                            style="display:inline;"
                                            onsubmit="return confirm('Are you sure you want to delete this survey?');">
                                            <button class="btn btn-outline"
                                                style="padding: 0.4rem 0.8rem; font-size: 0.8rem; color: var(--accent-color); border-color: rgba(244, 114, 182, 0.2);">Delete</button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty surveys}">
                            <tr>
                                <td colspan="5" style="text-align:center;color:var(--text-secondary);padding:30px;">No
                                    surveys yet. Click "+ Create New Survey".</td>
                            </tr>
                        </c:if>
                    </table>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>