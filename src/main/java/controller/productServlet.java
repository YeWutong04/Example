package controller;

import bean.product;
import service.productService;
import util.ConstantsUtils;
import util.ImageUtils;
import util.PageUtils;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.File;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.util.List;
import java.util.UUID;

@MultipartConfig
@WebServlet("/productServlet")
public class productServlet extends BaseServlet {
    private productService productservice = new productService();
    private ImageUtils imageutils = new ImageUtils();

    public String queryAllProduct(HttpServletRequest request, HttpServletResponse response){
        String title = request.getParameter("key");
        String pageNum = request.getParameter("pageNum");
        System.out.println("搜索词："+title);
        System.out.println("当前页："+pageNum);

        PageUtils list = productservice.findAllProduct(title,"0",Integer.parseInt(pageNum),6);

        System.out.println(list.toString());


        request.setAttribute("key",title);
        request.setAttribute(ConstantsUtils.PAGEUTILS,list);

        return "front/product.jsp";
    }

    public String queryProductByid(HttpServletRequest request, HttpServletResponse response){
        String productid = request.getParameter("productid");


        product product = productservice.findProductByid(productid);

        List<product> list = productservice.findProductFS(productid);

        request.setAttribute(ConstantsUtils.PRODUCTS,product);
        request.setAttribute(ConstantsUtils.FIRSTPRODUCT,list.get(0));
        request.setAttribute(ConstantsUtils.LASTPRODUCT,list.get(1));

        return "front/productDetails.jsp";
    }

    //后台查看商品
    public String queryProductBack(HttpServletRequest request, HttpServletResponse response){
        String title = request.getParameter("key");
        String pageNum = request.getParameter("pageNum");
        //获取上下架状态
        String status = request.getParameter("status");
        System.out.println("搜索词："+title);
        System.out.println("当前页："+pageNum);

        PageUtils list = productservice.findAllProduct(title,status,Integer.parseInt(pageNum),10);

        System.out.println(list.toString());

        request.setAttribute("key",title);
        request.setAttribute(ConstantsUtils.PAGEUTILS,list);
        request.setAttribute("status",status);
        return "back/manageProduct.jsp";
    }

    //添加商品
    public String addProduct(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.setCharacterEncoding("UTF-8");
        String title = request.getParameter("title");
        String description = request.getParameter("description");

        //获取Part对象
        Part imageFile = request.getPart("image");
        //指定上传的路径
        String path = request.getServletContext().getRealPath("/resources/image/product");
        //从part中获取新的图片
        String image = imageutils.imageFile(imageFile,path);

        //添加商品
        int i = productservice.addProduct(title,image,description);

        return queryProductBack(request,response);
    }

    //更新上下架状态
    public String updateProductStatus(HttpServletRequest request, HttpServletResponse response){
        String updateStatus = request.getParameter("updateStatus");
        String product_id = request.getParameter("product_id");

        int i =productservice.updateProductStatus(product_id,updateStatus);

        return queryProductBack(request,response);
    }

}
