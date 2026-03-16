package com.nr.io;


import java.io.IOException;
import java.io.PrintWriter;
import java.util.Iterator;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CheckBox")
public class CheckBox extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			// 값 추출
		
		
			String[] vals = request.getParameterValues("chk");
			
			for (String s : vals) {
				System.out.println(s);
			}
			
			
			// 브라우저에 뭘 쓰고 싶음(html)
			response.setCharacterEncoding("utf-8");
			
			PrintWriter out = response.getWriter();
			out.print("<html>");
		
			out.print("<head>");
			out.print("<meta charset=\"UTF-8\">");
			out.print("</head>");
			
			out.print("<body>");
			

			
			out.print("</body>");
			
			out.print("</html>");
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	}

}
