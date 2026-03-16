package com.benr.tag.core;

import javax.servlet.http.HttpServletRequest;
import java.time.LocalDate;

public class CoreM {
    public static void work(HttpServletRequest req) {
    // 1.값 받기

        int year = Integer.parseInt(req.getParameter("y"));
        System.out.println(year);

        int curYear = LocalDate.now().getYear();
        int age = curYear - year + 1;
        req.setAttribute("age", age);


    }
}
