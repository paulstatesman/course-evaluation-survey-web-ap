<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Available Surveys</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content">
                <header style="margin-bottom: 2rem;">
                    <h1>Available Surveys</h1>
                    <p style="color: var(--text-secondary);">Browse and participate in active surveys.</p>
                </header>

                <c:if test="${not empty message}">
                    <div
                        style="padding: 1rem 1.5rem; background: rgba(16, 185, 129, 0.2); color: #10b981; border-radius: 12px; margin-bottom: 2rem; font-weight: 500;">
                        ${message}
                    </div>
                </c:if>

                <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 1.5rem;">
                    <c:forEach var="s" items="${surveys}">
                        <div class="glass glass-interactive"
                            style="padding: 2rem; display: flex; flex-direction: column; justify-content: space-between;">
                            <div>
                                <h3 style="margin-bottom: 0.5rem; font-size: 1.2rem;">${s.title}</h3>
                                <p style="color: var(--text-secondary); margin-bottom: 1.5rem;">${s.description}</p>
                                <div style="display: flex; gap: 0.5rem; margin-bottom: 2rem;">
                                    <c:if test="${s.status == 'PUBLISHED'}"><span
                                            class="badge badge-active">${s.status}</span></c:if>
                                    <c:if test="${s.status != 'PUBLISHED'}"><span
                                            class="badge badge-pending">${s.status}</span></c:if>
                                    <span class="badge"
                                        style="background: rgba(255,255,255,0.1); color: var(--text-primary);">${s.accessType}</span>
                                </div>
                            </div>
                            <div>
                                <c:if test="${s.status == 'PUBLISHED'}">
                                    <a href="/surveys/${s.id}/take" class="btn btn-primary"
                                        style="display: block; text-align: center;">Take Survey</a>
                                </c:if>
                                <c:if test="${s.status != 'PUBLISHED'}">
                                    <span
                                        style="display: block; text-align: center; color: var(--text-secondary); padding: 0.75rem; background: rgba(0,0,0,0.2); border-radius: 12px; font-weight: 500;">Not
                                        available</span>
                                </c:if>
                            </div>
                        </div>
                    </c:forEach>
                    <c:if test="${empty surveys}">
                        <div class="glass"
                            style="grid-column: 1 / -1; padding: 3rem; text-align: center; color: var(--text-secondary);">
                            No surveys currently available.
                        </div>
                    </c:if>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>