<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<html>
<head>
    <title>Student Registration</title>
</head>
<body>

<h2>
    ${student.id == null ? "Student Registration Form" : "Update Student"}
</h2>

<form:form
        action="${pageContext.request.contextPath}${student.id == null ? '/student/save' : '/student/update'}"
        modelAttribute="student"
        method="post">

    <form:hidden path="id"/>

    <label>Full Name:</label>
    <form:input path="fullName"/>
    <form:errors path="fullName" cssStyle="color:red"/>
    <br><br>

    <label>Email:</label>
    <form:input path="email"/>
    <form:errors path="email" cssStyle="color:red"/>
    <br><br>

    <label>Mobile:</label>
    <form:input path="mobile"/>
    <form:errors path="mobile" cssStyle="color:red"/>
    <br><br>

    <label>Age:</label>
    <form:input path="age" type="number"/>
    <form:errors path="age" cssStyle="color:red"/>
    <br><br>

    <label>Course:</label>
    <form:input path="course"/>
    <form:errors path="course" cssStyle="color:red"/>
    <br><br>

    <button type="submit">
        ${student.id == null ? "Save Student" : "Update Student"}
    </button>

</form:form>

<br>

<a href="${pageContext.request.contextPath}/student/list">
    View All Students
</a>

</body>
</html>