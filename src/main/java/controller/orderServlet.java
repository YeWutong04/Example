package controller;

import bean.order;
import service.orderService;
import util.ConstantsUtils;
import util.PageUtils;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/orderServlet")
public class orderServlet extends BaseServlet {
    private orderService orderService = new orderService();

    //用户查看自己的订单
    public String toMyOrder(HttpServletRequest request, HttpServletResponse response){
        String session_userid = request.getParameter("user_id");
        List<order> list = orderService.findAllOrderByuserid(session_userid);

        request.setAttribute(ConstantsUtils.ORDERS,list);
        return "front/myOrder.jsp";
    }

    //后台查看所有订单
    public String queryOrderBack(HttpServletRequest request, HttpServletResponse response){
        String key = request.getParameter("key");
        String payStatus = request.getParameter("payStatus");
        String pageNum = request.getParameter("pageNum");

        PageUtils list = orderService.findAllOrder(key,payStatus,Integer.parseInt(pageNum),10);

        request.setAttribute(ConstantsUtils.PAGEUTILS,list);
        request.setAttribute("key",key);
        request.setAttribute("payStatus",payStatus);

        return "back/manageOrder.jsp";
    }

    //后台取消订单
    public String updateOrderStatus(HttpServletRequest request, HttpServletResponse response){
        String order_id = request.getParameter("order_id");
        int i = orderService.updateOrderStatus(order_id,0);
        return queryOrderBack(request,response);
    }

    //用户下单
    public String addOrder(HttpServletRequest request, HttpServletResponse response){
        String buyNum = request.getParameter("buyNum");
        String user_id = request.getParameter("user_id");
        String combo_id = request.getParameter("combo_id");
        String amount = request.getParameter("amounts");

        int i = orderService.addOrder(user_id,combo_id,buyNum,amount);

        return toMyOrder(request,response);
    }

    public String toPay(HttpServletRequest request, HttpServletResponse response){
        String order_id = request.getParameter("order_id");
        //根据订单编号查找订单信息
        order order = orderService.findAllOrderByorder_id(order_id);

        request.setAttribute("order",order);

        return "alipay/index.jsp";
    }
    public String toClosePay(HttpServletRequest request, HttpServletResponse response){
        return "alipay/alipay.trade.close.jsp";
    }
    public String toPagePay(HttpServletRequest request, HttpServletResponse response){
        return "alipay/alipay.trade.page.pay.jsp";
    }
    public String toQueryPay(HttpServletRequest request, HttpServletResponse response){
        return "alipay/alipay.trade.query.jsp";
    }
    public String toRefundPay(HttpServletRequest request, HttpServletResponse response){
        return "alipay/alipay.trade.refund.jsp";
    }
    public String toRefundQueryPay(HttpServletRequest request, HttpServletResponse response){
        return "alipay/alipay.trade.fastpay.refund.query.jsp";
    }
    public String toNotify_url(HttpServletRequest request, HttpServletResponse response){
        return "alipay/notify_url.jsp";
    }
    public String toReturn_url(HttpServletRequest request, HttpServletResponse response){
        return "alipay/return_url.jsp";
    }
}
