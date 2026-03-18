<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Survey Questions</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content" style="max-width: 900px; margin: 0 auto;">
                <header
                    style="margin-bottom: 2rem; display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <h1>Questions for: ${survey.title}</h1>
                        <p style="color: var(--text-secondary);">Manage questions and their answer options.</p>
                    </div>
                    <a href="/initiator/dashboard" class="btn btn-outline">Back to Dashboard</a>
                </header>

                <div class="glass" style="padding: 2.5rem; margin-bottom: 2rem;">
                    <h3>Add New Question</h3>
                    <form method="post" action="/initiator/surveys/${survey.id}/questions/add">
                        <div style="display: flex; gap: 1rem; align-items: flex-end; flex-wrap: wrap;">
                            <div class="form-group" style="flex: 1; margin-bottom: 0;">
                                <label>Question Text</label>
                                <input type="text" name="questionText" placeholder="Enter your question here..."
                                    required />
                            </div>
                            <div class="form-group" style="width: 100px; margin-bottom: 0;">
                                <label>Order</label>
                                <input type="number" name="orderNum" placeholder="Order" value="1" min="1"
                                    style="width: 100%; padding: 0.75rem 1rem; background: #ffffff !important; border: 1px solid #cbd5e1 !important; border-radius: 12px; color: #000 !important;" />
                            </div>
                            <button type="submit" class="btn btn-primary" style="height: 48px;">+ Add Question</button>
                        </div>
                    </form>
                </div>

                <h3 style="margin-bottom: 1.5rem;">Questions (${questions.size()})</h3>
                <c:forEach var="q" items="${questions}" varStatus="i">
                    <div class="glass glass-interactive"
                        style="padding: 1.5rem; margin-bottom: 1.5rem; border-left: 4px solid var(--primary-color);">
                        <h4 style="color: #fff; margin-bottom: 1rem; font-size: 1.1rem;">${i.count}. ${q.questionText}
                        </h4>
                        <form method="post" action="/initiator/surveys/${survey.id}/questions/${q.id}/options/add">
                            <div style="display: flex; gap: 1rem;">
                                <input type="text" name="optionText" placeholder="Add answer option..." required
                                    style="flex: 1;" />
                                <button type="submit" class="btn btn-outline"
                                    style="color: var(--secondary-color); border-color: rgba(129, 140, 248, 0.3);">+
                                    Option</button>
                            </div>
                        </form>
                    </div>
                </c:forEach>
                <c:if test="${empty questions}">
                    <div class="glass" style="text-align:center;color:var(--text-secondary);padding:30px;">
                        No questions yet.
                    </div>
                </c:if>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>