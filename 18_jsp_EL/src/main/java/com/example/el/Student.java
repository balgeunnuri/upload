package com.example.el;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@NoArgsConstructor
@AllArgsConstructor
@Data
public class Student {
    // 결과 뭐 쓸지
    private String name;
    private  double mid;
    private  double last;
    private  double avg;
    private String grade;

}
