package com.example.el;

import javax.servlet.http.HttpServletRequest;
import java.lang.reflect.Array;
import java.util.ArrayList;

public class M {
    public static void calc(HttpServletRequest request) {
        String name = request.getParameter("n");
        double mid = Double.parseDouble(request.getParameter("m"));
        double last = Double.parseDouble(request.getParameter("l"));

        System.out.println(name);
        System.out.println(mid);
        System.out.println(last);

        double avg = (mid + last) / 2;

        String grade = "F";
        if (avg >= 90) {
            grade = "A";
        } if (avg >= 80) {
            grade = "B";
        } if (avg >= 70) {
            grade = "C";
        }


        Student student = new Student(name, mid, last, avg, grade);
        System.out.println(student);
        request.setAttribute("student", student);

        ////////////////////////////

        request.setAttribute("a", "asdf");
        request.setAttribute("b", 12);

        int[] ar = {3,6,9};
        request.setAttribute("c", ar);

        Student[] ss = new Student[2];
        ss[0] = student;
        Student s1 = new Student();
        s1.setName("s1");
        s1.setMid(90);
        s1.setLast(90);
        s1.setAvg(90);
        s1.setGrade("A");

        request.setAttribute("d", ss);

        ArrayList<Student> students = new ArrayList<>();
        students.add(student);
        students.add(ss[0]);
        students.add(ss[1]);
        students.add(new Student("s2", 60, 70, 75, "B"));
        request.setAttribute("students", students);


    }
}
