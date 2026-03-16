<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

p : <%=request.getParameter("p") %> <br>
m : <%=request.getParameter("m") %> <br>
rr : <%=request.getParameter("rr") %> <br>


<%
	// 값 받아서 쓰기 계산 X -> Model
%>


<h2> <%= request.getParameter("howmuch") %>원 부족하시넹여 </h2>
<hr>
<%= request.getParameter("asd") %>원이 모자라욥
<hr>
<%= request.getAttribute("asdasd") %>
</body>
</html>