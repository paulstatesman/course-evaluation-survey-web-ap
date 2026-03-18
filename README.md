# Course Evaluation Survey System

A comprehensive web-based course evaluation system built with Spring MVC, JSP, JSTL, and MySQL.

## Features

### User Roles
- **Administrator**: Manages courses, teacher approvals, and overall system
- **Survey Initiator**: Creates and manages surveys for course evaluations
- **Teacher**: Views surveys for their assigned courses and monitors participation
- **Respondent**: Students or guests who answer surveys

### Core Functionality
- ✅ User registration and authentication
- ✅ Teacher registration with admin approval workflow
- ✅ Course management and teacher assignments
- ✅ Survey creation with questions and multiple-choice options
- ✅ Configurable survey access (authenticated users or guests)
- ✅ Survey response collection and results viewing
- ✅ Email notifications for survey confirmations

## Technical Stack
- **Backend**: Spring Boot 3.2.5, Spring MVC, JDBC
- **Frontend**: JSP, JSTL, CSS
- **Database**: MySQL
- **Security**: BCrypt password hashing
- **Build Tool**: Maven

## Database Setup

1. Create the database using the provided SQL script:
```bash
mysql -u root -p < database.sql
```

2. Update MySQL credentials in `src/main/resources/application.properties`:
```properties
spring.datasource.username=root
spring.datasource.password=your_mysql_password
```

## Running the Application

1. Compile the application:
```bash
mvn clean compile
```

2. Run the application:
```bash
mvn spring-boot:run
```

3. Access the application at: `http://localhost:8095`

## Default Admin Account
- **Username**: admin
- **Password**: admin123

## Functional Requirements Implemented

| ID | Requirement | Status |
|----|-------------|---------|
| FR1 | Teacher Registration | ✅ |
| FR2 | Teacher Approval | ✅ |
| FR3 | Course Management | ✅ |
| FR4 | Teacher Assignment | ✅ |
| FR5 | Survey Creation | ✅ |
| FR6 | Survey Questions | ✅ |
| FR7 | Survey Options | ✅ |
| FR8 | Survey Access Settings | ✅ |
| FR9 | View Surveys | ✅ |
| FR10 | Respond to Survey | ✅ |
| FR11 | Email Confirmation | ✅ |
| FR12 | Survey Results | ✅ |
| FR13 | Survey Editing | ✅ |
| FR14 | Survey Deletion | ✅ |
| FR15 | Teacher Dashboard | ✅ |
| FR16 | Initiator Dashboard | ✅ |

## Project Structure

```
src/main/java/com/evaluation/courseevaluationsystemapp/
├── controller/          # Spring MVC controllers
├── dao/                # Data access objects
├── model/              # Entity models
├── service/            # Business logic layer
└── CourseEvaluationSystemAppApplication.java

src/main/webapp/
├── WEB-INF/views/
│   ├── admin/          # Admin dashboard and management pages
│   ├── auth/           # Login and registration pages
│   ├── common/         # Header, footer, and shared components
│   ├── initiator/      # Survey initiator pages
│   ├── respondent/     # Survey response pages
│   └── teacher/        # Teacher dashboard pages
└── resources/
    └── css/
        └── style.css  # Application styling
```

## Usage Instructions

### For Administrators
1. Login with default admin account
2. Approve pending teacher registrations
3. Create and manage courses
4. Assign teachers to courses
5. Monitor system activity

### For Survey Initiators
1. Register as an initiator (auto-approved)
2. Create surveys linked to specific courses
3. Add questions with multiple-choice options
4. Set survey access permissions
5. View survey results and analytics

### For Teachers
1. Register as a teacher (requires admin approval)
2. View surveys for assigned courses
3. Monitor student participation
4. Access survey results for your courses

### For Respondents
1. Access available surveys (login or as guest)
2. Complete survey questions
3. Submit responses
4. Receive email confirmations when configured

## Configuration

### Email Configuration
Update the following properties in `application.properties`:
```properties
spring.mail.host=your_smtp_server
spring.mail.port=587
spring.mail.username=your_email@example.com
spring.mail.password=your_app_password
```

### Database Configuration
Ensure MySQL is running and update connection details in `application.properties`.

## Security Features
- Password hashing with BCrypt
- Session-based authentication
- Role-based access control
- SQL injection prevention with parameterized queries
- Input validation and sanitization
