<%--
  Created by IntelliJ IDEA.
  User: 10841
  Date: 2022/3/9
  Time: 9:45
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

 <%--动态获取路径--%>
 <c:set var="rpath" value="${pageContext.request.contextPath}"></c:set>

<!DOCTYPE html>

<head>
    <title>${session_user}的订单</title>
    <!-- Bootstrap core CSS -->
    <link href="${rpath}/resources/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <script src="${rpath}/resources/jquery/jquery.min.js"></script>
    <script src="${rpath}/resources/bootstrap/js/bootstrap.min.js"></script>

</head>

<script>
    function submitForm(){
        var result = window.confirm("是否开始支付该订单");
        if(result){
            return true;
        }return false;
    }
</script>

<body>
<nav class="navbar  navbar-fixed-top navbar-transparent" role="navigation">
    <div class="container" style="border-bottom: skyblue">
        <div class="navbar-header">
            <a class="navbar-brand" href="#"></a>
            <img src="${rpath}/resources/image/index/swimlogo.png" style="width:80px;margin-right: 30px;">
            </a>
        </div>
        <div>
            <!--向左对齐-->
            <ul class="nav navbar-nav  navbar-left">
                <li><a href="${rpath}/indexServlet?method=queryIndex">首页</a></li>
                <li><a href="${rpath}/productServlet?method=queryAllProduct&&pageNum=1">服务介绍</a></li>
                <li><a href="${rpath}/comboServlet?method=queryAllCombo&&pageNum=1&&product_id=0">套餐选购 </a></li>
                <li><a href="${rpath}/indexServlet?method=toChatUser">咨询室</a></li>
            </ul>
            <ul class="nav navbar-nav navbar-right">
                <c:choose>
                    <c:when test="${empty session_user}">
                        <li><a href="${rpath}/userServlet?method=toRegister"><span class="glyphicon glyphicon-user"></span> 注册</a></li>
                        <li><a href="${rpath}/userServlet?method=toLogin"><span class="glyphicon glyphicon-log-in"></span> 登录</a></li>
                    </c:when>
                    <c:otherwise>
                        <li class="dropdown">
                            <a href="#" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false"><span class="glyphicon glyphicon-user"></span>&nbsp;${session_user} <span class="caret"></span></a>

                            <ul class="dropdown-menu">
                                <li><a href="${rpath}/orderServlet?method=toMyOrder&user_id=${session_userid}">我的订单</a></li>
                                <li><a href="${rpath}/userServlet?method=logout">退出</a></li>

                            </ul>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
            </ul>
        </div>
    </div>
</nav>
<style type="text/css">
    .navbar .navbar-nav>li>a {color: #ffffff;}
    .navbar-nav>li>a:hover{background-color:#6495ED}

    .nav .open>a, .nav .open>a:focus, .nav .open>a:hover{
        background-color:#6495ED ;
    }

    .dropdown-menu>li>a:hover{
        background-color: #6495ED;

    }

    .navbar-nav>li>a:focus {
        background-color: #6495ED;
        border-color: #337ab7;
    }

    .jumbotron {
        background: none;
        margin-bottom: 0;
        min-height: 50%;
        background-repeat: no-repeat;
        background-position: center;
        -webkit-background-size: cover;
        background-size: cover;
        z-index:111110;

        position: absolute;
        left: 200px;
        top:150px;
        color:#ffffff;


    }

    #div1{
        height:280px;
        background-size:cover;
        color:#ffffff;
    }

    #div2{
        height:280px;
        background-size: cover;
        color:#ffffff;
    }

    #div3{
        height:280px;
        background-size: cover;
        color:#ffffff;
    }

    .btn btn-primary{
        bottom: 0px;
    }

    #row1{
        background-image: url("${rpath}/resources/image/index/background5.jpg");
        background-size:cover;
        color:#ffffff;
    }

    #row2{
        background-image: url("${rpath}/resources/image/index/background5.jpg");
        background-size: cover;
    }


    #back1{
        margin-bottom: 0px;
        background-size: cover;
    }

</style>

<div class="row" id="row1">
    <h4>
        &nbsp;
    </h4>
    <h2 class="text-center">
        ————————————————————————————————————————
    </h2>
    <div class="container" style="height: 600px;width: 1080px;background-color:#f9f9f9" id="back1">
            <div style="height: 10px;">
                <ol class="breadcrumb">
                <li class="active">婴幼儿游泳馆商城</li>
                <li class="active">我的订单</li>
            </ol></div><p>&nbsp;</p>
            <div class="table-responsive" data-spy="scroll" data-target="#myScrollspy" data-offset="0"
                 style="overflow:auto; position: relative;height: 550px;" >
                <table class="table table-hover table-bordered table-striped">
                    <c:forEach var="orders" items="${orders}">
                        <thead>
                        <tr style="background-color: #1E9FFF">
                            <th style="width: 20%">订单号</th>
                            <th style="width: 10%">购买人账号</th>
                            <th style="width: 10%">订单状态</th>
                            <th style="width: 10%">支付状态</th>
                            <th style="width: 10%">订单金额</th>
                            <th style="width: 20%">下单时间</th>
                            <th style="width: 10%">操作</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr style="color: black">
                            <td>${orders.order_id}</td>
                            <td>${orders.user_id}</td>
                            <td>

                                <c:if test="${orders.orderStatus eq '0'}">
                                    <button type="button" class="btn btn-danger" >已取消</button>
                                </c:if>
                                <c:if test="${orders.orderStatus eq '1'}">
                                    <button type="button" class="btn btn-success">已下单</button>
                                </c:if>
                            </td>
                            <td>
                                <c:if test="${orders.payStatus eq '0'}">
                                    <button type="button" class="btn btn-warning">未支付</button>
                                </c:if>
                                <c:if test="${orders.payStatus eq '1'}">
                                    <button type="button" class="btn btn-success">已支付</button>
                                </c:if>

                            </td>
                            <td>${orders.amount}</td>
                            <td>${orders.time}</td>
                            <td>
                                <c:if test="${orders.orderStatus == 1}">
                                    <c:if test="${orders.payStatus == 0}">
                                        <form action="${rpath}/orderServlet?" method="post" onsubmit="return submitForm()">
                                            <input name="method" value="toPay" hidden>
                                            <input name="order_id" value="${orders.order_id}" hidden>
                                            <button type="submit" class="btn btn-danger" > 支付</button>
                                        </form>

                                    </c:if>
                                </c:if>

                            </td>
                        </tr>
                        </tbody>
                                <thead style="color: black">
                                <tr>
                                    <th style="width: 20%">套餐编号</th>
                                    <th style="width: 10%">图片</th>
                                    <th style="width: 10%">名称</th>
                                    <th style="width: 10%">原价</th>
                                    <th style="width: 10%">优惠价</th>
                                    <th style="width: 20%">数量</th>
                                    <th style="width: 10%"></th>
                                </tr>
                                </thead>
                            <tbody>
                            <tr style="color: black">
                                <td>${orders.combo.combo_id}</td>
                                <td>
                                    <img alt="商品图片" src="${rpath}/resources/image/product/${orders.combo.image}" width="auto" height="50px;">
                                </td>
                                <td>${orders.combo.title}</td>
                                <td>${orders.combo.price}</td>
                                <td>
                                    <a style="color: red">${orders.combo.xj}</a>
                                </td>
                                <td>×${orders.buyNum}</td>
                            </tr>
                            </tbody>
                    </c:forEach>

                </table>

                <h2>&nbsp;</h2>
            </div>
    </div>

    <h4>
        &nbsp;
    </h4>

    <div class="container-fluid"><div class="row clearfix" id="row2">
        <div class="col-md-3 column">
            <p>
                &nbsp;
            </p>
            <p>
                &nbsp;
            </p>
            <h2>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;联系我们
            </h2>
            <h3>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/Connect Us
            </h3>
        </div>
        <div class="col-md-3 column">
            <p>
                &nbsp;
            </p>
            <h3>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;婴幼儿游泳定制服务
            </h3>
            <h5>
                &nbsp;
            </h5>
            <h4>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;地址：湖北省武汉市江夏区AB路CDE号
            </h4>
            <h4>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;邮编:100000
            </h4>
            <h4>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;电话:400-888-8888
            </h4>
        </div>
        <div class="col-md-3 column">
            <p>
                &nbsp;
            </p>
            <h3>
                &nbsp;
            </h3>
            <h5>
                &nbsp;
            </h5>
            <h4>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;传真:000-11112222
            </h4>
            <h4>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;手机:123-4567-8900
            </h4>
            <h4>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;邮箱:website@qq.com
            </h4>
        </div>
        <div class="col-md-3 column">
            <h2>
                &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;关注我们
            </h2>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<img  alt="140*140" src="${rpath}/resources/image/index/swim%20qrcode.png" style="width: 140px; height: 140px;">
        </div>
        <div class="col-md-12 column">
            <div class="text-center">
                <h5>
                    Copyright © Infant Swimming Pool. All Rights Reserved.
                </h5>
            </div>
        </div>
    </div>
    </div>



</div>
</div>

</body>
</html>

