
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Student Details</title>
</head>
<body>

<h2>Student Details</h2>

<table border="1" cellpadding="10" cellspacing="0">

    <tr>
        <th>ID</th>
        <td>${student.id}</td>
    </tr>

    <tr>
        <th>Full Name</th>
        <td>${student.fullName}</td>
    </tr>

    <tr>
        <th>Email</th>
        <td>${student.email}</td>
    </tr>

    <tr>
        <th>Mobile</th>
        <td>${student.mobile}</td>
    </tr>

    <tr>
        <th>Age</th>
        <td>${student.age}</td>
    </tr>

    <tr>
        <th>Course</th>
        <td>${student.course}</td>
    </tr>

    <tr>
        <th>Created At</th>
        <td>${student.createdAt}</td>
    </tr>

    <tr>
        <th>Updated At</th>
        <td>${student.updatedAt}</td>
    </tr>

</table>

<br>

<a href="${pageContext.request.contextPath}/student/list">
    Back to Student List
</a>

</body>
</html>
