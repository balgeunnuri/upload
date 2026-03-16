package com.benr.tag.core;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "CoreC", value = "/core")
public class CoreC extends HttpServlet {

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
      request.setAttribute("content", "core/core.jsp");
       request.getRequestDispatcher("main.jsp").forward(request,response);
    }


    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        CoreM.work(req);
        // 어디로?
        req.setAttribute("content", "core/core_result.jsp");
        req.getRequestDispatcher("main.jsp").forward(req,resp);
    }

    public void destroy() {
    }
}