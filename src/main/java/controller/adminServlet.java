package controller;

import bean.admin;
import bean.swimPool;
import bean.user;
import service.adminService;
import service.swimpoolService;
import util.ConstantsUtils;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/adminServlet")
public class adminServlet extends BaseServlet {
    private adminService Service  = new adminService();
    private service.swimpoolService swimpoolService =new swimpoolService();

    //跳转
    public String toLogin(HttpServletRequest request, HttpServletResponse response)throws IOException{
        request.setAttribute("msg","");
        return "back/adminLogin.jsp";
    }

    //登录
    public String login(HttpServletRequest request, HttpServletResponse response)throws IOException {
        String user_id = request.getParameter("user_id");
        String user_pwd = request.getParameter("password");

        System.out.println("管理员登录验证");
        admin admin = Service.findAdminByidAndpwd(user_id, user_pwd);

        if (admin == null) {
            //没找到该管理员，登录失败
            request.setAttribute("msg", "账号或者密码错误！");
            return "back/adminLogin.jsp";
        } else {
            swimPool swimPool = swimpoolService.findSwimpool("1");
            request.setAttribute(ConstantsUtils.SWIMPOOL,swimPool);

            System.out.println("管理员登录成功");
            request.getSession().setAttribute(ConstantsUtils.SESSION_ADMIN,admin.getAdmin_Name());
            request.getSession().setAttribute(ConstantsUtils.SESSION_ADMINID,admin.getAdmin_id());
            return "back/manageMain.jsp";
        }
    }

    //跳转注册
    public String toRegister(HttpServletRequest request, HttpServletResponse response)throws IOException{
        request.setAttribute("msg","");

        return "back/adminRegister.jsp";
    }

    public String register(HttpServletRequest request, HttpServletResponse response)throws IOException{
        request.setCharacterEncoding("utf-8");
        String name = request.getParameter("name");
        /*name = new String(name.getBytes("iso-8859-1"),"UTF-8");*/

        String admin_id = request.getParameter("user_id");
        String password = request.getParameter("password");
        String swimPoolid = request.getParameter("swimPool_id");

        System.out.println(admin_id+"开始注册");
        int i = Service.register(admin_id,password,name,swimPoolid);

        if(i ==1){
            System.out.println("管理员注册成功");
            return "back/adminLogin.jsp";
        }else {
            request.setAttribute("msg5","注册失败！");
            return "back/adminRegister.jsp";
        }

    }
}
