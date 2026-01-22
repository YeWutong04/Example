package controller;

import bean.product;
import service.newService;
import service.productService;
import util.ConstantsUtils;
import util.ImageUtils;
import util.PageUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;
import java.util.List;

@MultipartConfig
@WebServlet("/newServlet")
public class newServlet extends BaseServlet {
    private newService newservice = new newService();
    private ImageUtils imageutils = new ImageUtils();

    //后台查看新闻
    public String queryNewBack(HttpServletRequest request, HttpServletResponse response){
        String title = request.getParameter("key");
        String pageNum = request.getParameter("pageNum");

        //获取上下架状态
        String status = request.getParameter("status");
        System.out.println("搜索词："+title);
        System.out.println("当前页："+pageNum);

        PageUtils list = newservice.findAllNew(title,status,Integer.parseInt(pageNum),10);

        System.out.println(list.toString());


        request.setAttribute("key",title);
        request.setAttribute(ConstantsUtils.PAGEUTILS,list);
        request.setAttribute("status",status);
        return "back/manageNew.jsp";
    }

    //后台添加新闻
    public String addNews(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
//        String swimPool_id = request.getParameter("swimPool_id");
        String swimPool_id = "1";
        String title = request.getParameter("title");
        String content = request.getParameter("content");

        System.out.println(content);
        Part imageFile = request.getPart("image");
        //指定上传的路径
        String path = request.getServletContext().getRealPath("/resources/image/product");
        //从part中获取新的图片
        String image = imageutils.imageFile(imageFile,path);

        int i = newservice.addNew(swimPool_id,title,content,image);



        return queryNewBack(request,response);
    }

    //删除新闻
    public String deleteNew(HttpServletRequest request, HttpServletResponse response){
        String swimPool_id = "1";
        String new_id = request.getParameter("new_id");

        int i = newservice.deleteNew(new_id);

        return queryNewBack(request,response);
    }
}
