package com.benr.tag.unit;

import com.benr.tag.bmi.Model;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet(name = "unitc", value = "/unit")
public class UNITC extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException{
       request.setAttribute("contentPage", "unit/index.jsp");
        request.getRequestDispatcher("main.jsp").forward(request,response);

    }

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {

        UModel.unitCalc(request);

        request.setAttribute("contentPage", "unit/output.jsp");
        request.getRequestDispatcher("main.jsp").forward(request,response);

//         request.getRequestDispatcher("bmi/output.jsp").forward(request,response);

    }


}