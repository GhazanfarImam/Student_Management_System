
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
    <title>Student List</title>
</head>
<body>

<h2>All Students</h2>

<a href="${pageContext.request.contextPath}/student/add">
    Add New Student
</a>

<br><br>

<table border="1" cellpadding="10" cellspacing="0">

    <tr>
        <th>ID</th>
        <th>Full Name</th>
        <th>Email</th>
        <th>Mobile</th>
        <th>Age</th>
        <th>Course</th>
        <th>Actions</th>
    </tr>

    <c:forEach var="student" items="${students}">

        <tr>
            <td>${student.id}</td>
            <td>${student.fullName}</td>
            <td>${student.email}</td>
            <td>${student.mobile}</td>
            <td>${student.age}</td>
            <td>${student.course}</td>

            <td>
                <a href="${pageContext.request.contextPath}/student/view/${student.id}">
                    View
                </a>

                |

                <a href="${pageContext.request.contextPath}/student/edit/${student.id}">
                    Edit
                </a>

                |

                <form action="${pageContext.request.contextPath}/student/delete/${student.id}"
                      method="post"
                      style="display:inline;">

                    <button type="submit">Delete</button>

                </form>
            </td>
        </tr>

    </c:forEach>

</table>

</body>
</html>
