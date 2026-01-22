package controller;

import bean.news;
import bean.swimPool;
import service.newService;
import service.swimpoolService;
import util.ConstantsUtils;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * @author:明朝
 * @date :2022/3/7 22:37
 */
@SuppressWarnings("serial")
@WebServlet("/indexServlet")
public class indexServlet extends BaseServlet {
    //首页游泳馆信息展示
    private swimpoolService swimpoolService = new swimpoolService();

    public String queryIndex(HttpServletRequest request, HttpServletResponse response){

        swimPool swimPool = swimpoolService.findSwimpool("1");
        request.setAttribute(ConstantsUtils.SWIMPOOL,swimPool);

        //首页新闻信息展示
        newService newService = new newService();
        List<news> news = newService.findThridNews("1");
        request.setAttribute(ConstantsUtils.NEWS,news);
        return "front/index.jsp";
    }

    public String manageSwim(HttpServletRequest request, HttpServletResponse response){
        swimPool swimPool = swimpoolService.findSwimpool("1");
        request.setAttribute(ConstantsUtils.SWIMPOOL,swimPool);
        return "back/manageMain.jsp";
    }

    //用户跳转进入聊天室
    public String toChatUser(HttpServletRequest request, HttpServletResponse response){
        return "front/chatUser.jsp";
    }

    //管理员跳转进入聊天室
    public String toChatAdmin(HttpServletRequest request, HttpServletResponse response){
        return "back/chatAdmin.jsp";
    }

    //跳转到修改游泳馆信息页面
    public String toUpdateSwimpool(HttpServletRequest request, HttpServletResponse response){
        swimPool swimPool = swimpoolService.findSwimpool("1");
        request.setAttribute(ConstantsUtils.SWIMPOOL,swimPool);

        return "back/updateSwimpool.jsp";
    }

    public String updateSwimpool(HttpServletRequest request, HttpServletResponse response){
        String swimPool_id = request.getParameter("swimPool_id");
        String swimPool_name = request.getParameter("swimPool_name");
        String astart = request.getParameter("astart");
        String aend = request.getParameter("aend");
        String mstart = request.getParameter("mstart");
        String mend = request.getParameter("mend");
        String swimPool_address = request.getParameter("swimPool_address");
        String status = request.getParameter("status");

        int i = swimpoolService.updateSwimpool(swimPool_id,swimPool_name,swimPool_address,mstart,mend,astart,aend,status);

        return manageSwim(request,response);
    }
}
