<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<%
String valueStr = request.getParameter("value");
String unit = request.getParameter("unit"); //cm,m2,c,km

double value = Double.parseDouble(valueStr);
double result = 0;

String unit1="";
String unit2="";
String design="";

if(unit.equals("cm")){
result = value * 0.3937;
unit1="cm";
unit2="inch";
design="cm";
}
else if(unit.equals("m2")){
result = value * 0.3025;
unit1="㎡";
unit2="평";
design="m2";
}
else if(unit.equals("c")){
result = value * 1.8 + 32;
unit1="℃";
unit2="℉";
design="c";
}
else if(unit.equals("km")){
result = value * 0.621371;
unit1="km/h";
unit2="mi/h";
design="km";
}

String result1 = String.format("%.2f",result);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<link href="https://fonts.googleapis.com/css2?family=Pretendard:wght@400;600&display=swap" rel="stylesheet">

<style>

body{
font-family:'Pretendard',sans-serif;
display:flex;
justify-content:center;
align-items:center;
height:100vh;
margin:0;
background:#f4f6fb;
}

.resultCard{
width:330px;
padding:30px;
border-radius:15px;
box-shadow:0 10px 25px rgba(0,0,0,0.15);
text-align:center;
}

/* 단위별 디자인 */

.cm{
background:#e9e8ff;
}

.m2{
background:#e6f7ee;
}

.c{
background:#fff2dc;
}

.km{
background:#ffe9e9;
}

.value{
font-size:22px;
font-weight:600;
margin-top:10px;
}

.arrow{
font-size:28px;
margin:12px;
}

button{
margin-top:20px;
padding:10px 20px;
border:none;
border-radius:8px;
background:#555;
color:white;
cursor:pointer;
}

button:hover{
background:#333;
}

</style>

</head>

<body>

<div class="resultCard <%=design%>">

<h2>변환 결과</h2>

<div class="value">
<%=value%> <%=unit1%>
</div>

<div class="arrow">↓</div>

<div class="value">
<%=result1%> <%=unit2%>
</div>

<a href="NewFile.html">
<button>돌아가기</button>
</a>

</div>

</body>
</html>