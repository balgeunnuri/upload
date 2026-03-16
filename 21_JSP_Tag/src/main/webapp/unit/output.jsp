<%--
  Created by IntelliJ IDEA.
  User: soldesk
  Date: 2026-03-16
  Time: 오후 3:42
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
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

<div class="resultCard ${result2.design}">

    <h2>변환 결과</h2>

    <div class="value">
        ${result2.value} ${result2.unit1}
    </div>

    <div class="arrow">↓</div>

    <div class="value">
        ${result2.result1} ${result2.unit2}
    </div>

<%--    <a href="NewFile.html">--%>
        <button onclick="history.back()">돌아가기</button>
<%--    </a>--%>

</div>

</body>
</html>
