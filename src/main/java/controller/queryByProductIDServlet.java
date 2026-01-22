package controller;

import bean.product;
import com.fasterxml.jackson.databind.ObjectMapper;
import service.productService;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/queryByProductIDServlet")
public class queryByProductIDServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request,response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String product_id = request.getParameter("product_id");
        productService productservice = new productService();
        product product = productservice.findProductByid(product_id);

        System.out.println("新选择的商品："+product.toString());
        //设置json的响应格式
        response.setContentType("application/json;charset=utf-8");
        //设置键值对
        Map<String,Object> map = new HashMap<>();

        if(product!=null){
            map.put("productExit",true);
            map.put("productid",product.getProduct_id());
            map.put("image",product.getImage());
            map.put("title",product.getTitle());
            map.put("msg","添加成功");
        }else {
            map.put("productExit",false);
            map.put("productid",product.getProduct_id());
            map.put("image",product.getImage());
            map.put("title",product.getTitle());
            map.put("msg","亲，该商品已经取消上架了，请再看看其他的商品");
        }
        //json
        ObjectMapper mapper = new ObjectMapper();
        mapper.writeValue(response.getWriter(),map);
    }
}
