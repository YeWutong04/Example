package controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import service.adminService;
import service.userService;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/registerCheckServlet")
public class registerCheckServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request,response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        //判断是用户还是管理员注册
        String status = request.getParameter("vu");
        System.out.println(status);
        //用户注册校验
        if(status.equals("user")){
            //获取用户名，校验是否注册过
            String userName = request.getParameter("user_id");
            System.out.println("检查用户是否注册："+userName);
            //设置响应的json格式
            response.setContentType("application/json;charset=utf-8");
            Map<String,Object> map = new HashMap<>();

            userService Service = new userService();
            if(Service.findUserByid(userName)!=null){
                map.put("userExit",true);
                map.put("msg","用户账号已经被注册");
                System.out.println("yes");
            }else {
                map.put("userExit",false);
                map.put("msg","可用");
                System.out.println("no");
            }

            //json
            ObjectMapper mapper = new ObjectMapper();
            mapper.writeValue(response.getWriter(),map);
        }else {
            //获取用户名，校验是否注册过
            String admin_id = request.getParameter("user_id");
            System.out.println("检查管理员是否注册："+admin_id);
            //设置响应的json格式
            response.setContentType("application/json;charset=utf-8");
            Map<String,Object> map = new HashMap<>();

            adminService Service = new adminService();
            if(Service.findAdminByid(admin_id)!=null){
                map.put("userExit",true);
                map.put("msg","管理员账号已经被注册");
                System.out.println("yes");
            }else {
                map.put("userExit",false);
                map.put("msg","可用");
                System.out.println("no");
            }

            //json
            ObjectMapper mapper = new ObjectMapper();
            mapper.writeValue(response.getWriter(),map);
        }

    }
}
