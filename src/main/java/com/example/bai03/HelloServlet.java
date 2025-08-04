package com.example.bai03;

import java.io.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import com.example.bai03.Entity.Customer;

@WebServlet(name = "helloServlet", value = "/hello-servlet")
public class HelloServlet extends HttpServlet {
    private final List<Customer> customers = new ArrayList<>();

    public void init() {
        customers.add(new Customer(1,"Nguyễn Văn A", LocalDate.of(1983,8,20),"Hà Nội","https://www.bom.edu.vn/upload/2025/03/anh-dai-dien-dep-cho-nu-anime-9.webp"));
        customers.add(new Customer(2,"Đào Văn B", LocalDate.of(1999,2,11),"Hà Nội","https://www.bom.edu.vn/upload/2025/03/anh-dai-dien-dep-cho-nu-anime-4.webp"));
        customers.add(new Customer(3,"Phạm Thị C", LocalDate.of(1995,4,25),"Hà Nội","https://www.bom.edu.vn/upload/2025/03/anh-dai-dien-dep-cho-nu-anime-6.webp"));
        customers.add(new Customer(4,"Bàng Trọng D", LocalDate.of(1985,1,12),"Hà Nội","https://www.bom.edu.vn/upload/2025/03/anh-dai-dien-dep-cho-nu-anime-7.webp"));
        customers.add(new Customer(5,"Nguyễn Xuân E", LocalDate.of(1998,7,22),"Hà Nội","https://www.bom.edu.vn/upload/2025/03/anh-dai-dien-dep-cho-nu-anime-9.webp"));


    }

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
       request.setAttribute("customers", customers);
       request.getRequestDispatcher("index.jsp").forward(request,response);
    }

    public void destroy() {
    }
}