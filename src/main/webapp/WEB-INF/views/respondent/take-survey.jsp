<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Take Survey</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content" style="max-width: 800px; margin: 0 auto;">
                <div class="glass"
                    style="padding: 2.5rem; margin-bottom: 2rem; border-left: 5px solid var(--primary-color);">
                    <h1 style="margin-bottom: 1rem;">${survey.title}</h1>
                    <p style="color: var(--text-secondary);">${survey.description}</p>
                </div>

                <form method="post" action="/surveys/${survey.id}/submit">
                    <c:if test="${survey.accessType == 'GUEST'}">
                        <div class="glass" style="padding: 2rem; margin-bottom: 2rem;">
                            <div class="form-group" style="margin-bottom: 0;">
                                <label>Your Email (for confirmation)</label>
                                <input type="email" name="email" placeholder="Enter your email address" required />
                            </div>
                        </div>
                    </c:if>

                    <c:forEach var="q" items="${questions}" varStatus="i">
                        <div class="glass glass-interactive" style="padding: 2rem; margin-bottom: 1.5rem;">
                            <h3 style="margin-bottom: 1.5rem; font-size: 1.1rem; color: #fff;">Question ${i.count}:
                                ${q.questionText}</h3>
                            <c:forEach var="opt" items="${requestScope['options_'.concat(q.id)]}">
                                <label
                                    style="display: flex; align-items: center; gap: 1rem; padding: 1rem 1.5rem; border: 1px solid rgba(255,255,255,0.1); border-radius: 12px; margin-bottom: 0.8rem; cursor: pointer; transition: all var(--transition-fast); background: rgba(0,0,0,0.2);">
                                    <input type="radio" name="question_${q.id}" value="${opt.id}" required
                                        style="width: auto; margin: 0; padding: 0;" />
                                    <span
                                        style="color: #fff; font-weight: 500; font-size: 1rem;">${opt.optionText}</span>
                                </label>
                            </c:forEach>
                            <c:if test="${empty requestScope['options_'.concat(q.id)]}">
                                <p style="color: var(--text-secondary); font-style: italic;">No options defined yet.</p>
                            </c:if>
                        </div>
                    </c:forEach>

                    <div style="margin-top: 3rem; margin-bottom: 4rem;">
                        <button type="submit" class="btn btn-primary"
                            style="width: 100%; padding: 1rem; font-size: 1.1rem;">Submit Survey</button>
                    </div>
                </form>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>