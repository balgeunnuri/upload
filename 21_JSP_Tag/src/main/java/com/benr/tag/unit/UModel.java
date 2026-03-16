package com.benr.tag.unit;

import com.benr.tag.bmi.Result;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;

public class UModel {
    public static void unitCalc(HttpServletRequest request) throws IOException {


        String valueStr = request.getParameter("value");
        String unit = request.getParameter("unit"); //cm,m2,c,km

        double value = Double.parseDouble(valueStr);
        double result = 0;

        String unit1="";
        String unit2="";
        String design="";

        if(unit.equals("cm")){
            result = value * 0.3937;
            unit1="cm";
            unit2="inch";
            design="cm";
        }
        else if(unit.equals("m2")){
            result = value * 0.3025;
            unit1="㎡";
            unit2="평";
            design="m2";
        }
        else if(unit.equals("c")){
            result = value * 1.8 + 32;
            unit1="℃";
            unit2="℉";
            design="c";
        }
        else if(unit.equals("km")){
            result = value * 0.621371;
            unit1="km/h";
            unit2="mi/h";
            design="km";
        }

        String result1 = String.format("%.2f",result);

        UResult r = new UResult(value, unit1, unit2, design, result1);
        System.out.println(r);
        request.setAttribute("result2", r);

    }
}
