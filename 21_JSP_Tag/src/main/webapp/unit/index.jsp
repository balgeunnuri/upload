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
    <meta charset="UTF-8">

    <link href="https://fonts.googleapis.com/css2?family=Pretendard:wght@400;600&display=swap" rel="stylesheet">

    <style>

        body{
            font-family: 'Pretendard', sans-serif;
            background:linear-gradient(135deg,#e8f0ff,#f3f6ff);
            display:flex;
            justify-content:center;
            align-items:center;
            height:100vh;
            margin:0;
        }

        .card{
            width:320px;
            background:white;
            padding:30px;
            border-radius:15px;
            box-shadow:0 8px 20px rgba(0,0,0,0.1);
            text-align:center;
        }

        h2{
            margin-bottom:20px;
        }

        input,select{
            width:85%;
            padding:10px;
            margin:10px 0;
            border-radius:8px;
            border:1px solid #ccc;
            font-size:14px;
        }

        button{
            width:90%;
            padding:12px;
            margin-top:10px;
            border:none;
            border-radius:8px;
            background:#4c7dff;
            color:white;
            font-size:15px;
            cursor:pointer;
            transition:0.2s;
        }

        button:hover{
            background:#355fe6;
        }

    </style>
</head>
<body>
<div class="card">

    <form action="unit" method="post">

        <h2>단위 변환</h2>

        변환할 값
        <br>
        <input type="number" name="value" required="required" step="any" placeholder="숫자를 입력하세요">

        <br>

        <select name="unit">
            <option value="cm">cm → inch</option>
            <option value="m2">㎡ → 평</option>
            <option value="c">℃ → ℉</option>
            <option value="km">km/h → mi/h</option>
        </select>

        <button>변환하기</button>

    </form>

</div>

</body>
</html>
