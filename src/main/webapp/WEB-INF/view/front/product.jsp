<%--
  Created by IntelliJ IDEA.
  User: 10841
  Date: 2022/3/7
  Time: 10:09
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%--动态获取路径--%>
<c:set var="rpath" value="${pageContext.request.contextPath}"></c:set>


<!DOCTYPE html>
<head>
    <meta charset="utf-8">
    <title>产品介绍</title>
</head>

<!-- Bootstrap core CSS -->
<link href="${rpath}/resources/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
<script src="${rpath}/resources/jquery/jquery.min.js"></script>
<script src="${rpath}/resources/bootstrap/js/bootstrap.min.js"></script>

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

    .media-body{

    }


</style>

<div class="row" id="row1">
    <h4>
    &nbsp;
    </h4>
    <h2 class="text-center">
        ————————————————————&nbsp;&nbsp;服 务 介 绍&nbsp;&nbsp;————————————————————
    </h2>
    <h3 class="text-center">
        Service Introduction
    </h3>

    <div class="col-md-4"></div>
    <div class="col-md-4">
        <form class="navbar-form" style="margin: 0px auto;display: table" action="${rpath}/productServlet?">
            <div class="form-group">
                <input type="text" class="form-control" placeholder="Search" style="width: 300px" name="key" value="${key}">
            </div>
            <input type="text" hidden value="1" name="pageNum">
            <input type="text" hidden value="queryAllProduct" name="method">
            <button type="submit" class="btn btn-default">Submit</button>
        </form>
    </div>
    <div class="col-md-12">&nbsp;</div>


    <div class="container">
        <!-- Three columns of text below the carousel -->
        <div class="col-md-12" style="height: 430px;">
            <c:forEach items="${pageUtils.list}" var="products">
                <div class="col-md-4">
                    <div class="text-center" >
                        <img class="img-circle" src="${rpath}/resources/image/product/${products.image}"  width="140" height="140" href="${rpath}/productServlet?method=queryProductByid&&productid=${products.product_id}">
                        <h2>
                            <a href="${rpath}/productServlet?method=queryProductByid&&productid=${products.product_id}" style="color: white">${products.title}</a>
                        </h2>


                        <h2></h2>
                    </div>
                </div>
            </c:forEach>
        </div>

        <div class="col-md-4">
            <ul class="pagination">
                <li><a>共有${pageUtils.totalRecord}个服务，共${pageUtils.totalPage }页，当前为${pageUtils.pageNum}页</a></li>
            </ul>
        </div>
        <div class="col-md-4">
            <div class="text-center">
                <ul class="pagination">
                    <%--如果当前页为第一页时，就没有上一页这个超链接显示 --%>

                    <c:if test="${pageUtils.pageNum > 1 && pageUtils.pageNum <= pageUtils.totalPage}">
                        <li><a href="${rpath}/productServlet?method=queryAllProduct&&pageNum=${pageUtils.pageNum-1}&&key=${key}">上一页</a></li>
                    </c:if>
                    <c:if test="${pageUtils.pageNum == 1 && pageUtils.pageNum != pageUtils.totalPage}">
                        <li ><a href="">&nbsp首&nbsp&nbsp页&nbsp</a></li>
                    </c:if>
                    <c:forEach begin="${pageUtils.start}" end="${pageUtils.end}" step="1" var="i">
                        <c:if test="${pageUtils.pageNum == i}">
                            <li class="active"><a href="${rpath}/productServlet?method=queryAllProduct&&pageNum=${i}&&key=${key}">${i}</a></li>
                        </c:if>
                        <c:if test="${pageUtils.pageNum != i}">
                            <li><a href="${rpath}/productServlet?method=queryAllProduct&&pageNum=${i}&&key=${key}">${i}</a></li>
                        </c:if>
                    </c:forEach>
                    <c:if test="${pageUtils.pageNum >= 1 && pageUtils.pageNum < pageUtils.totalPage}">
                        <li><a href="${rpath}/productServlet?method=queryAllProduct&&pageNum=${pageUtils.pageNum+1}&&key=${key}">下一页</a></li>
                    </c:if>
                    <c:if test="${pageUtils.pageNum != 1 && pageUtils.pageNum == pageUtils.totalPage}">
                        <li><a href="">&nbsp尾&nbsp&nbsp页&nbsp</a></li>
                    </c:if>

                    <%--&lt;%&ndash;如果当前页不是第一页也不是最后一页，则有上一页和下一页这个超链接显示 &ndash;%&gt;
                    <c:if test="${pageUtils.pageNum > 1 && pageUtils.pageNum.pageNum < pageUtils.pageNum.totalPage}">
                        <li>共有${pageUtils.totalRecord}个服务，共${pageUtils.totalPage }页，当前为${pageUtils.pageNum}页</li>
                        <li><a href="${rpath}/queryAllProduct?pageNum=${pageUtils.pageNum-1}">上一页</a></li>
                        <c:forEach begin="${pageUtils.start}" end="${pageUtils.end}" step="1" var="i">
                            <c:if test="${pageUtils.pageNum == i}">
                                <li>
                                    <a href="#">${i}</a>
                                </li>
                            </c:if>
                            <c:if test="${pageUtils.pageNum != i}">
                                <li>
                                    <a href="${rpath}/queryAllProduct?pageNum=${i}">${i}</a>
                                </li>
                            </c:if>
                        </c:forEach>
                        <li><a href="${rpath}/queryAllProduct?pageNum=${pageUtils.pageNum+1}">下一页</a></li>
                    </c:if>--%>

                </ul>
            </div>
        </div>


    </div>

    <div class="container-fluid" style="background-color: black">
        <div class="row clearfix" id="row2">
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
        </div>
    </div>
</div>

</body>

</html>
