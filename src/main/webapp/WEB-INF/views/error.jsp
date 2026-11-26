
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Application Error</title>
</head>
<body>

<h2>Something Went Wrong!</h2>

<p style="color:red;">
    ${errorMessage}
</p>

<br>

<a href="${pageContext.request.contextPath}/student/list">
    Back to Student List
</a>

</body>
</html>
