package com.example.el.age;

import java.io.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import javax.servlet.annotation.*;

@WebServlet(name = "aa", value = "/age")
public class HelloServlet extends HttpServlet {


    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
       // 일 시키기
   request.getRequestDispatcher("age/index.jsp").forward(request, response);

        // 어디로 갈지?


    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Model.makeInfo(req);
        req.getRequestDispatcher("age/output.jsp").forward(req, resp);
    }

    public void destroy() {
    }
}