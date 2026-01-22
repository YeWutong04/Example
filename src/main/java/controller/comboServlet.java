package controller;

import bean.combo;
import bean.product;
import bean.productCombo;
import service.comboService;
import service.orderService;
import service.productService;
import util.ConstantsUtils;
import util.ImageUtils;
import util.PageUtils;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@MultipartConfig
@WebServlet("/comboServlet")
public class comboServlet extends BaseServlet {
    private comboService comboservice = new comboService();
    private productService productservice = new productService();
    private ImageUtils imageutils = new ImageUtils();
    private orderService orderService = new orderService();

    //查询所有套餐
    public String queryAllCombo(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String title = request.getParameter("key");
        String pageNum = request.getParameter("pageNum");
        String product_id = request.getParameter("product_id");
//        String status = request.getParameter("status");
        String status = "0";
        System.out.println("搜索词：" + title);
        System.out.println("当前页：" + pageNum);

        //展示左侧产品类型列表
        List<product> products = productservice.findAllProductInCombo();

        int pid = Integer.parseInt(product_id);
        PageUtils list = new PageUtils();
        if(pid!=0){
            //根据商品类型以及关键词分页
             list = comboservice.findAllCombo(product_id, title, "0", Integer.parseInt(pageNum), 6);
        }else {
            //选择全部查看套餐表
             list = comboservice.findComboNoProduct(title, "0", Integer.parseInt(pageNum), 6);
        }


        request.setAttribute("key", title);
        request.setAttribute("product_id", product_id);
        request.setAttribute(ConstantsUtils.PRODUCTS, products);
        request.setAttribute("status", status);
        request.setAttribute(ConstantsUtils.PAGEUTILS, list);

        return "front/combo.jsp";
    }

    //根据套餐编号查找指定套餐
    public String queryComboByid(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String combo_id = request.getParameter("combo_id");
        combo combo = comboservice.findComboByid(combo_id);

        //统计已经下单且已支付的套餐数量
        int sales = orderService.countSalesBycombo_id(combo_id);
        List<product> list = comboservice.findProductBycomboid(combo_id);
        request.setAttribute("combo", combo);
        request.setAttribute(ConstantsUtils.PRODUCTS, list);
        request.setAttribute("sales",sales);

        return "front/comboDetails.jsp";
    }

    //后台查询
    public String queryComboback(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String title = request.getParameter("key");
        String pageNum = request.getParameter("pageNum");

        String status = request.getParameter("status");
        System.out.println("搜索词：" + title);
        System.out.println("当前页：" + pageNum);

        //展示左侧产品类型列表
        List<product> products = productservice.findAllProductInCombo();

        //根据商品类型以及关键词分页
        PageUtils list = comboservice.findComboNoProduct(title, status, Integer.parseInt(pageNum), 10);

        request.setAttribute("key", title);

        request.setAttribute(ConstantsUtils.PRODUCTS, products);
        request.setAttribute("status", status);
        request.setAttribute(ConstantsUtils.PAGEUTILS, list);

        return "back/manageCombo.jsp";
    }

    //更新上下架状态
    public String updateComboStatus(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String updateStatus = request.getParameter("updateStatus");
        String combo_id = request.getParameter("combo_id");

        int i = comboservice.updateComboStatus(combo_id, updateStatus);

        return queryComboback(request, response);
    }

    //跳转到添加套餐页面
    public String toAddCombo(HttpServletRequest request, HttpServletResponse response) {
        String pageNum = request.getParameter("pageNum");
        System.out.println("当前页："+pageNum);

        PageUtils list = productservice.findAllProduct("","0",Integer.parseInt(pageNum),10000);

        System.out.println(list.toString());


        request.setAttribute(ConstantsUtils.PAGEUTILS,list);
        return "back/addCombo.jsp";
    }

    //添加套餐
    public String addCombo(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String title = request.getParameter("title");
        String price = request.getParameter("price");
        String discount = request.getParameter("discount");
        String description = request.getParameter("description");
        String stock = request.getParameter("stock");

        //获取Part对象
        Part imageFile = request.getPart("image");
        //指定上传的路径
        String path = request.getServletContext().getRealPath("/resources/image/product");
        //从part中获取新的图片
        String image = imageutils.imageFile(imageFile,path);

        //获取产品套餐关系的连接字符串
        String productID = request.getParameter("productID");

        int i = comboservice.addCombo(productID,title,price,discount,image,description,stock);

        return toAddCombo(request,response);
    }

    //删除套餐
    public String delCombo(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String combo_id = request.getParameter("combo_id");
        //假删除，将状态位改为2，已删除
        int i = comboservice.updateComboStatus(combo_id, "2");

        return queryComboback(request,response);
    }
}

