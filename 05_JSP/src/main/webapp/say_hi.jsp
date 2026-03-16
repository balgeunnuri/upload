<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<%
	int age = Integer.parseInt(request.getParameter("age"));
	String resultAge = null;
	if (age >= 20) {
		resultAge = "안녕하세요";
	} else {
		resultAge = "안녕";
	}
	%>
	
	<h1><%= resultAge %></h1>
	
	
	

</body>
</html>