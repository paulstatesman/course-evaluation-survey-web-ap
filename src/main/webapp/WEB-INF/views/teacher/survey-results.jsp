<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Survey Results</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content">
                <header
                    style="margin-bottom: 2rem; display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <h1>Results: ${survey.title}</h1>
                        <p style="color: var(--text-secondary);">View student feedback and survey responses.</p>
                    </div>
                    <a href="/teacher/dashboard" class="btn btn-outline">Back to Dashboard</a>
                </header>

                <div style="margin-bottom: 1.5rem;">
                    <span class="badge badge-active" style="font-size: 1rem; padding: 0.5rem 1rem;">Total Responses:
                        ${responses.size()}</span>
                </div>

                <div class="glass" style="padding: 2rem;">
                    <table>
                        <tr>
                            <th>Question</th>
                            <th>Selected Option</th>
                            <th>Respondent</th>
                        </tr>
                        <c:forEach var="r" items="${responses}">
                            <tr>
                                <td style="font-weight: 500;">Q${r.questionId}</td>
                                <td style="color: var(--text-secondary);">Option #${r.optionId}</td>
                                <td style="color: var(--text-secondary);">${not empty r.respondentEmail ?
                                    r.respondentEmail : 'Anonymous'}</td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty responses}">
                            <tr>
                                <td colspan="3" style="text-align:center;color:var(--text-secondary);padding:30px;">No
                                    responses yet.</td>
                            </tr>
                        </c:if>
                    </table>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>