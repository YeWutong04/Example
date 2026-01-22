package controller;

import bean.news;
import bean.swimPool;
import bean.user;
import com.fasterxml.jackson.databind.ObjectMapper;
import service.newService;
import service.swimpoolService;
import service.userService;
import util.ConstantsUtils;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/userServlet")
public class userServlet extends BaseServlet {
    private userService Service = new userService();
    private swimpoolService swimpoolService =new swimpoolService();

    //跳转
    public String toLogin(HttpServletRequest request, HttpServletResponse response)throws IOException{
        request.setAttribute("msg","");
        return "front/userLogin.jsp";
    }

    //登录
    public String login(HttpServletRequest request, HttpServletResponse response)throws IOException{
        String user_id = request.getParameter("user_id");
        String user_pwd = request.getParameter("password");


        user user = Service.findUserByidAndpwd(user_id,user_pwd);

        if(user==null){
            //没找到该用户，登录失败
            request.setAttribute("msg","账号或者密码错误！");
            return "front/userLogin.jsp";
        }else {
            swimPool swimPool = swimpoolService.findSwimpool("1");
            request.setAttribute(ConstantsUtils.SWIMPOOL,swimPool);

            //首页新闻信息展示
            newService newService = new newService();
            List<news> news = newService.findThridNews("1");
            request.setAttribute(ConstantsUtils.NEWS,news);


            request.getSession().setAttribute(ConstantsUtils.SESSION_USER,user.getUser_Name());
            request.getSession().setAttribute(ConstantsUtils.SESSION_USERID,user.getUser_id());
            return "front/index.jsp";
        }

    }

    //退出
    public String logout(HttpServletRequest request, HttpServletResponse response)throws IOException{

        String user =(String)request.getSession().getAttribute(ConstantsUtils.SESSION_USER);
        String admin =(String)request.getSession().getAttribute(ConstantsUtils.SESSION_ADMIN);
        System.out.println("u"+user+"a"+admin);
        if(user!=null){
            //根据key将session中的用户信息清除
            request.getSession().removeAttribute(ConstantsUtils.SESSION_USER);
            request.getSession().removeAttribute(ConstantsUtils.SESSION_USERID);
            return "front/index.jsp";
        }else if(admin!=null){
            request.getSession().removeAttribute(ConstantsUtils.SESSION_ADMIN);
            request.getSession().removeAttribute(ConstantsUtils.SESSION_ADMINID);
            return "back/adminLogin.jsp";
        }return "front/index.jsp";
    }

    //跳转注册
    public String toRegister(HttpServletRequest request, HttpServletResponse response)throws IOException{
        request.setAttribute("msg","");

        return "front/userRegister.jsp";
    }

    public String register(HttpServletRequest request, HttpServletResponse response)throws IOException{
        request.setCharacterEncoding("utf-8");
        String name = request.getParameter("name");
       /* name = new String(name.getBytes("iso-8859-1"),"UTF-8");*/

        String user_id = request.getParameter("user_id");
        String password = request.getParameter("password");

        String email = request.getParameter("email");
        System.out.println(user_id+"开始注册");
        int i = Service.register(user_id,name,password,email);

        if(i ==1){
            System.out.println("注册成功");
            return "front/userLogin.jsp";
        }else {
            request.setAttribute("msg5","注册失败！");
            return "front/userRegister.jsp";
        }

    }

}
