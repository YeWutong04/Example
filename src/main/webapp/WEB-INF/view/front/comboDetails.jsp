<%--
  Created by IntelliJ IDEA.
  User: 10841
  Date: 2022/3/8
  Time: 11:23
  To change this template use File | Settings | File Templates.
--%>
<%--
  Created by IntelliJ IDEA.
  User: 10841
  Date: 2022/3/7
  Time: 14:21
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%--动态获取路径--%>
<c:set var="rpath" value="${pageContext.request.contextPath}"></c:set>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>套餐详情介绍</title>

</head>

<!-- Bootstrap core CSS -->
<link href="${rpath}/resources/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
<script src="${rpath}/resources/jquery/jquery.min.js"></script>
<script src="${rpath}/resources/bootstrap/js/bootstrap.min.js"></script>

<script>
    //数量的加减控制
    function num(flag){
        //获取当前购买数量
        //value获取指定标签的值，返回字符串
        //使用parseInt()转为int型

        var buyNum = parseInt($("#buyNum").val());
        //获取最大库存
        var max = ${combo.stock};

        var newNum ;
        if(flag == "sub" && buyNum>1){
            newNum = buyNum-1;
            $("#buyNum").val(buyNum-1);
        } else if(flag == "add" ){
            if( buyNum < max)<%--也可以写作 buyNum < "${detailProduct.stock}"，el表达式为jsp代码写入js需要加引号--%>
            {
                newNum = buyNum+1;
                $("#buyNum").val(buyNum + 1);
            }else{
                newNum = max;
                $("#buyNum").val(newNum);
            }
        }
        var p = ${combo.xj};
        var amount = parseFloat(p)*newNum;
        $("#orderNums").html(newNum);
        $("#amount").html(amount.toFixed(2));
        $("#amounts").val(amount.toFixed(2))
    }

    //数量的校验，防止用户输入数字以外的其他字符
    $(function (){
        $("#buyNum").blur(function (){
            //获取输入的值
            var buyNum=$(this).val();
            var max = parseInt('${combo.stock}');
            var newNum;
            //首先对字符类型进行校验，以及小于1
            if(isNaN(buyNum) || parseInt(buyNum)<1){
                //置为最小值1
                $(this).val(1);
                newNum = 1;
            }else {
                //判断输入值是否高于库存，或者小数
                if(parseInt(buyNum)<parseInt(max)){
                    //向上取整
                    $(this).val(Math.ceil(buyNum));
                    newNum = Math.ceil(buyNum);
                }else {
                    //最大值为库存
                    $(this).val(max);
                    newNum = max;
                }
            }
            var p = ${combo.xj};
            var amount = parseFloat(p)*newNum;
            $("#orderNums").html(newNum);
            $("#amount").html(amount.toFixed(2));
            $("#amounts").val(amount.toFixed(2))
        })
    })

    //表单的onsubmit方法，将按钮类型调为 submit
    function submitForm(){
        var buyNum = $("#buyNum").val();
        if(${empty session_user}){
            alert("当前尚未登录，请登录后再进行购买操作");
            return false;
        }else {
            var result = window.confirm("确定购买 "+buyNum+" 套 "+'${combo.title}'+" 吗？")
            if(result){
                return true;
            }else {
                return false;
            }

        }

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
        background-image: url("${rpath}/resources/image/index/indexb1.jpg");
        background-size:cover;
        color:#ffffff;
    }

    #div2{
        height:280px;
        background-image: url("${rpath}/resources/image/index/indexb2.jpg");
        background-size: cover;
        color:#ffffff;
    }

    #div3{
        height:280px;
        background-image: url("${rpath}/resources/image/index/indexb3.jpg");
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
    <div class="container" style="height: 730px;width: 1080px;background-color:#f9f9f9" id="back1">
        <h4>
            <ul class="breadcrumb">
                <li><a href="#">首页</a></li>
                <li><a href="#">套餐选购</a></li>
                <li class="active">${combo.title}</li>
            </ul>
        </h4>
        <div class="col-md-12" >
            <h2 class="text-center" style="color: black">
                ${combo.title}
            </h2>
            <h4 class="text-right"  style="color: black">&nbsp;销量:&nbsp;<span id="sales">${sales}</span></h4>
            <hr style="border-color: black">

        </div>


        <div class="col-md-12">
            <div class="media" style="margin: 0px auto;display: table;">
                <a class="pull-left"  href="#">
                    <img class="media-object" src="${rpath}/resources/image/product/${combo.image}" style="width: 400px;height: 300px;" alt="...">
                </a>


                <div class="media-body" id="ser" >

                    <div table class="table  table-striped" style="word-break:break-all; word-wrap:break-word;">
                        <h4 class="text-left" style="color: black">&nbsp;&nbsp;&nbsp;原 价:  ¥${combo.p}</h4>
                        <h4 class="text-left" style="color: red">优惠价:  ¥${combo.xj}</h4>
                        <h4 class="text-left" style="color: black" >&nbsp;&nbsp;库 存:  ${combo.stock}</h4>
                        <h4 style="color: #0f0f0f">套餐介绍：</h4>

                        <textarea readonly style="width: 600px;height: 100px;resize: none;color: black">&nbsp;&nbsp;${combo.description}</textarea>
                    </div>

                    <form class="form-horizontal" role="form" id="form" action="${rpath}/orderServlet?" method="post" onsubmit="return submitForm()">
                        <div class="form-group" style="width: 600px">
                            <label  class="col-sm-2 control-label" style="color: #0f0f0f;">数量:</label>

                            <span class="glyphicon glyphicon-minus" style="cursor: pointer;color: black" onclick="num('sub')"></span>
                            <input style="width: 100px;color: black" id="buyNum" name="buyNum" value="1" >
                            <span class="glyphicon glyphicon-plus" style="cursor: pointer;color: black" onclick="num('add')"></span>
                            <span>&nbsp;&nbsp;</span>

                            <button id="submit" class="btn btn-danger" type="submit"  style="float: right">提交订单
                                <span class="badge" id="orderNums">1</span>
                            </button>
                            <h4 style="color: black;float: right" >
                                    总金额:<span id="amount" style="color: red;">${combo.xj}</span>元&nbsp;
                                </h4>
                        </div>
                        <input name="user_id" value="${session_userid}" hidden>
                        <input name="combo_id" value="${combo.combo_id}" hidden>
                        <input name="method" value="addOrder" hidden>
                        <input name="amounts" id="amounts" value="${combo.xj}" hidden>
                    </form>
                </div>
            </div>
        </div>


        <div class="col-md-12">
            <p>&nbsp;</p>
            <hr style="border-color: black">
            <h5 style="color: #0f0f0f">包含产品服务内容：</h5>
            <div class="container">
                <!-- Three columns of text below the carousel -->
                <div class="row" style="width: 1080px;">
                    <c:forEach items="${products}" var="products">
                        <div class="col-md-2">
                            <div class="text-center">
                                <img class="img-circle" src="${rpath}/resources/image/product/${products.image}" alt="Generic placeholder image" width="100" height="100">
                                <p><a href="${rpath}/productServlet?method=queryProductByid&&productid=${products.product_id}">${products.title}</a></p>
                            </div>
                        </div><!-- /.col-lg-4 -->
                    </c:forEach>


                </div><!-- /.row -->
            </div>
        </div>


    </div>
    <p>&nbsp;</p>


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
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<img  alt="140*140" src="${rpath}/resources/image/index/swim qrcode.png" style="width: 140px; height: 140px;">
        </div>
        <div class="col-md-12 column">
            <div class="text-center">
                <h5>
                    Copyright © Infant Swimming Pool. All Rights Reserved.
                </h5>
            </div>
        </div>
    </div></div>





</div>
</body>
</html>


