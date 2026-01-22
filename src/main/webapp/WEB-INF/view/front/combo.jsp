<%--
  Created by IntelliJ IDEA.
  User: 10841
  Date: 2022/3/8
  Time: 8:34
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%--动态获取路径--%>
<c:set var="rpath" value="${pageContext.request.contextPath}"></c:set>

<!DOCTYPE html>

<head>
    <meta charset="utf-8">
    <title>套餐选购</title>
    <!-- Bootstrap core CSS -->
    <link href="${rpath}/resources/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <script src="${rpath}/resources/jquery/jquery.min.js"></script>
    <script src="${rpath}/resources/bootstrap/js/bootstrap.min.js"></script>
</head>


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

    #main-nav{
        background-color: #c4e3f3;
    }


</style>



<div class="row" id="row1">
    <h4>
        &nbsp;
    </h4>
    <h2 class="text-center">
        ————————————————————&nbsp;&nbsp;套 餐 选 购&nbsp;&nbsp;————————————————————
    </h2>
    <h3 class="text-center">
        Package purchase
    </h3>




    <div class="container">
        <!-- Three columns of text below the carousel -->

        <form class="navbar-form" style="margin: 0px auto;display: table;"action="${rpath}/comboServlet?">
            <div class="form-group">
                <input type="text" class="form-control" placeholder="Search" style="width: 300px" name="key" value="${key}">
            </div>
            <input type="text" hidden name="method" value="queryAllCombo">
            <input type="text" hidden name="product_id" value="${product_id}">
            <input type="text" hidden value="1" name="pageNum">
            <button type="submit" class="btn btn-default">Submit</button>
        </form>
        <p>&nbsp;</p>
        <div class="container-fluid">
            <div class="row" >
                <div class="col-md-2" data-spy="scroll" data-target="#myScrollspy" data-offset="0"
                     style="overflow:auto; position: relative;height: 450px;" >
                    <ul id="main-nav" class="nav nav-tabs nav-stacked" style="">
                        <c:if test="${product_id == 0}">
                            <li class="active">
                                <a href="${rpath}/comboServlet?method=queryAllCombo&&pageNum=1&&product_id=0">
                                    <i class="glyphicon glyphicon-th-large"></i>全部
                                </a>
                            </li>
                        </c:if>
                        <c:if test="${product_id != 0}">
                            <li >
                                <a href="${rpath}/comboServlet?method=queryAllCombo&&pageNum=1&&product_id=0">
                                    <i class="glyphicon glyphicon-th-large"></i>全部
                                </a>
                            </li>
                        </c:if>

                        <c:forEach items="${products}" var="products" varStatus="">
                            <c:if test="${product_id == products.product_id}">
                                <li class="active">
                                    <a href="${rpath}/comboServlet?method=queryAllCombo&&pageNum=1&&product_id=${products.product_id}" >
                                        <i class="glyphicon glyphicon-th-large"></i>
                                            ${products.title}
                                    </a>
                                </li>
                            </c:if>
                            <c:if test="${product_id != products.product_id}">
                                <li >
                                    <a href="${rpath}/comboServlet?method=queryAllCombo&&pageNum=1&&product_id=${products.product_id}" >
                                        <i class="glyphicon glyphicon-th-large"></i>
                                            ${products.title}
                                    </a>
                                </li>
                            </c:if>

                        </c:forEach>


                    </ul>
                </div>
                <div class="col-md-10" >
                    <div class="row" style="height: 430px;">
                        <c:forEach items="${pageUtils.list}" var="combos">
                            <div class="col-md-4">
                                <div class="text-center">
                                    <img class="img-circle" src="${rpath}/resources/image/product/${combos.image}" alt="Generic placeholder image" width="140" height="140">
                                    <h3 ><a href="${rpath}/comboServlet?method=queryComboByid&&combo_id=${combos.combo_id}" style="color: white ">${combos.title}</a></h3>

                                    <h5><a  href="#" style="color: red" >折享价：${combos.xj}</a></h5>
                                </div>

                            </div><!-- /.col-lg-4 -->
                        </c:forEach>
                    </div><!-- /.row -->

                    <div class="col-md-4">
                        <ul class="pagination">
                            <li><a>共有${pageUtils.totalRecord}个套餐，共${pageUtils.totalPage }页，当前为${pageUtils.pageNum}页</a></li>
                        </ul>
                    </div>
                    <div class="col-md-4">
                        <div class="text-center">
                            <ul class="pagination">
                                <%--如果当前页为第一页时，就没有上一页这个超链接显示 --%>

                                <c:if test="${pageUtils.pageNum > 1 && pageUtils.pageNum <= pageUtils.totalPage}">
                                    <li><a href="${rpath}/comboServlet?method=queryAllCombo&&pageNum=${pageUtils.pageNum-1}&&key=${key}&&product_id=${product_id}">上一页</a></li>
                                </c:if>
                                <c:if test="${pageUtils.pageNum == 1 && pageUtils.pageNum != pageUtils.totalPage}">
                                    <li ><a href="">&nbsp首&nbsp&nbsp页&nbsp</a></li>
                                </c:if>
                                <c:forEach begin="${pageUtils.start}" end="${pageUtils.end}" step="1" var="i">
                                    <c:if test="${pageUtils.pageNum == i}">
                                        <li class="active"><a href="${rpath}/comboServlet?method=queryAllCombo&&pageNum=${i}&&key=${key}&&product_id=${product_id}">${i}</a></li>
                                    </c:if>
                                    <c:if test="${pageUtils.pageNum != i}">
                                        <li><a href="${rpath}/comboServlet?method=queryAllCombo&&pageNum=${i}&&key=${key}&&product_id=${product_id}">${i}</a></li>
                                    </c:if>
                                </c:forEach>
                                <c:if test="${pageUtils.pageNum >= 1 && pageUtils.pageNum < pageUtils.totalPage}">
                                    <li><a href="${rpath}/comboServlet?method=queryAllCombo&&pageNum=${pageUtils.pageNum+1}&&key=${key}&&product_id=${product_id}">下一页</a></li>
                                </c:if>
                                <c:if test="${pageUtils.pageNum != 1 && pageUtils.pageNum == pageUtils.totalPage}">
                                    <li><a href="">&nbsp尾&nbsp&nbsp页&nbsp</a></li>
                                </c:if>

                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>





    </div>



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
    </div>
    </div>



</div>
</body>
</html>


