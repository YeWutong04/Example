package controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.apache.commons.mail.EmailException;
import util.QQEmailUtils;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/sendEmailServlet")
public class sendEmailServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request,response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");

        QQEmailUtils qqemail = new QQEmailUtils();
        //获取随机六位验证码
        String code = qqemail.random();

        try {
            //发送邮件
            qqemail.test(email,code);
            //设置响应的json格式
            response.setContentType("application/json;charset=utf-8");
            Map<String,Object> map = new HashMap<>();
            //键值对
            map.put("code",code);

            //json
            ObjectMapper mapper = new ObjectMapper();
            mapper.writeValue(response.getWriter(),map);
        } catch (EmailException e) {
            e.printStackTrace();
        }
    }
}
