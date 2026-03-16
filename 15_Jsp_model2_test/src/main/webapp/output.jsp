<%@ page import="com.benr.test.Information" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<!--
       Test

       Model2 방식 (MVC 패턴) 방식으로 구현
       - 값 뭉쳐 보내기

       결과 페이지
       - 회원 정보 확인 -
       이름 : ㅇㅇ
       나이 : ㅇㅇ
       성별 : ㅇㅇ
       관심사 : ㅇㅇ / ㅇㅇ / ㅇㅇ
   -->

<%--
View - 계산 X (model에서 이미 다 하고 온 거임)
여기는 값만 받는 곳.
--%>
<%
    Information info = (Information) request.getAttribute("information");
%>
<h1>- 회원 정보 확인 -</h1>
<h1> 이름 : <%= info.getName()%></h1>
<h1> 나이 : <%= info.getAge()%></h1>
<h1> 성별 : <%= info.getGender()%></h1>
<h1> 관심사 : <%= info.getHabit()%></h1>
<h1></h1>

</body>
</html>
