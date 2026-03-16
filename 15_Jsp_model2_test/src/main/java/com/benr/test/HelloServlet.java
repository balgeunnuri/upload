package com.benr.test;

import java.io.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import javax.servlet.annotation.*;

@WebServlet(name = "helloServlet", value = "/hello-servlet")
public class HelloServlet extends HttpServlet {


    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
       // 일 시키기
        Model.makeInfo(request);

        // 어디로 갈지?
        request.getRequestDispatcher("output.jsp").forward(request, response);


    }

    public void destroy() {
    }
}