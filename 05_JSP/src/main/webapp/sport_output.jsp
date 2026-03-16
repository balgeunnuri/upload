<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>
<%@page import="org.apache.jasper.tagplugins.jstl.core.ForEach"%>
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
	String[] sports = request.getParameterValues("sports");
	String resultSp = "";
	
	for (String sport : sports) {
		resultSp += sport + " ";
	}
	
	%>
	<h1>내가 선택한 스포츠 : <%= resultSp %></h1>
	
	
	<% for (String sport : sports) { %> 
		<h1> <%= sport %> </h1>
	<% } %> 
	
	<hr>
	version2. 
	
	<%
	
	// 프론트 value값 영어로 제한되어 있고 한글로 보여달라고 할 때.
	
	Map<String, String> vals = new HashMap();
		vals.put("soccer", "축구");
		vals.put("basketball", "농구");
		vals.put("badminton", "배드민턴");
	
		for(String s : sports){ %>
			<h1> <%=vals.get(s) %></h1>
		<% } %>

</body>
</html>