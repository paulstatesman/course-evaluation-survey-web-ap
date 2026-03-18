<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Edit Course</title>
    </head>

    <body>
        <%@ include file="/WEB-INF/views/common/header.jsp" %>
            <div class="content">
                <div class="glass" style="max-width: 500px; margin: 4rem auto; padding: 3rem;">
                    <h2 style="margin-bottom: 2rem;">Edit Course</h2>
                    <form method="post" action="/admin/courses/update">
                        <input type="hidden" name="id" value="${course.id}" />
                        <div class="form-group">
                            <label>Course Code</label>
                            <input type="text" name="code" value="${course.code}" required />
                        </div>
                        <div class="form-group">
                            <label>Course Name</label>
                            <input type="text" name="name" value="${course.name}" required />
                        </div>
                        <div class="form-group">
                            <label>Description</label>
                            <textarea name="description" rows="3"
                                style="width: 100%; background: rgba(0,0,0,0.2); border: 1px solid var(--border-color); border-radius: 12px; color: white; padding: 1rem;">${course.description}</textarea>
                        </div>
                        <div style="display: flex; gap: 1rem; margin-top: 2rem;">
                            <button type="submit" class="btn btn-primary" style="flex: 2;">Update Course</button>
                            <a href="/admin/courses" class="btn btn-outline"
                                style="flex: 1; text-align: center;">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
            <%@ include file="/WEB-INF/views/common/footer.jsp" %>
    </body>

    </html>