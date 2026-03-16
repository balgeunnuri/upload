<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@page import="com.oreilly.servlet.MultipartRequest"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="bmi.css">
</head>
<body>
<% 
// 서버상 경로
String path = request.getServletContext().getRealPath("uploadFile");
System.out.println(path);

// 파일 업로드 기능
// 2. mr 객체 생성
MultipartRequest mr = new MultipartRequest(request, path, 1024 * 1024 * 20, new DefaultFileRenamePolicy());

String n = mr.getParameter("name");
double h = Double.parseDouble(mr.getParameter("height"));
double w = Double.parseDouble(mr.getParameter("weight"));

String imgF = mr.getFilesystemName("imgFile");

	

		double heightM = h / 100;
		double bmi = w / (heightM*heightM);
		
		
	String bmi1 = "저체중";
		
	if (bmi>=35) {
		bmi1 = "3단계 비만";
	} else if (bmi>=30) {
		bmi1 = "2단계 비만";
	} else if (bmi>=25) {
		bmi1 = "1단계 비만";
	} else if (bmi>=23) {
		bmi1 = "비만전단계";
	} else if (bmi>=18.5) {
		bmi1 = "정상";
	} else {

	}
	
		
	String result = (bmi % 1 == 0) ? String.valueOf((int)bmi) : String.format("%.1f", bmi);
	String hResult = (h % 1 == 0) ? String.valueOf((int)h) : String.format("%.1f", h);
	String wResult = (w % 1 == 0) ? String.valueOf((int)w) : String.format("%.1f", w);
	
	
	
%>

<!-- 
<div> <h2> BMI 결과 </h2></div> <br>
<div>이름 <%=n %></div>
<div>키(CM) <%=hResult %></div>
<div>체중(KG) <%=wResult %></div>
<div>BMI <%=result %></div>
<div>결과 <%=bmi1 %></div>
<a href="bmi.html"> <button>다시하기</button> </a>
 -->

<div class="card">

<h2>BMI 결과</h2>

<div class="row">
<img id="img" style="width: 200px" src="uploadFile/<%= imgF%>">
</div>

<div class="row">
<span>이름</span>
<span><%=n %></span>
</div>

<div class="row">
<span>키 (CM)</span>
<span><%=hResult %></span>
</div>

<div class="row">
<span>체중 (KG)</span>
<span><%=wResult %></span>
</div>

<div class="row">
<span>BMI</span>
<span><%=result %></span>
</div>

<div class="row">
<span>결과</span>
<span><%=bmi1 %></span>
</div>



<a href="bmi.html">
<button>다시하기</button>
</a>

</div>






</body>
</html>