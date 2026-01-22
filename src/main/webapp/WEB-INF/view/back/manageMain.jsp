
<%--<%
	String path = request.getContextPath();
	String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%--动态获取路径--%>
<c:set var="rpath" value="${pageContext.request.contextPath}"></c:set>

<!DOCTYPE html>
<html lang="zh_CN">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>后台管理首页</title>
    <!-- Bootstrap core CSS -->
    <link href="${rpath}/resources/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <script src="${rpath}/resources/jquery/jquery.min.js"></script>
    <script src="${rpath}/resources/bootstrap/js/bootstrap.min.js"></script>

</head>

<script>
    $(function (){
        $("#updateSwimpool").click(function (){
            window.location = "${rpath}/indexServlet?method=toUpdateSwimpool";
        })
    })
</script>

<!-- 横幅导航条开始 -->
    <nav class="navbar" role="navigation">
        <div class="container-fluid">
            <div class="navbar-header">
                <a class="navbar-brand" href="#"></a>
                <img src="${rpath}/resources/image/index/swimlogo.png" style="width:80px;margin-right: 30px;">
                </a>
            </div>
            <div>
                <!--向左对齐-->
                <ul class="nav navbar-nav  navbar-left">
                    <li><a href="${rpath}/indexServlet?method=manageSwim&&swimpool_id=1">婴幼儿游泳馆后台管理系统</a></li>
                </ul>
                <ul class="nav navbar-nav navbar-right">
                    <li><a href="${rpath}/indexServlet?method=queryIndex"><span class="glyphicon glyphicon-log-in"></span> 进入官网</a></li>
                    <c:choose>
                        <c:when test="${empty session_admin}">
                            <li><a href="${rpath}/adminServlet?method=toRegister"><span class="glyphicon glyphicon-user"></span> 注册</a></li>
                            <li><a href="${rpath}/adminServlet?method=toLogin"><span class="glyphicon glyphicon-log-in"></span> 登录</a></li>
                        </c:when>
                        <c:otherwise>
                            <li class="dropdown">
                                <a href="#" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false"><span class="glyphicon glyphicon-user"></span>&nbsp;${session_admin} <span class="caret"></span></a>
                                <ul class="dropdown-menu">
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
        .navbar .navbar-nav>li>a {color:black;}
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

    </style>

<!-- 横幅导航条结束 -->
<!--  横幅下方的主体开始 -->
<div class="container-fixed">
    <div class="row">
        <div class="col-sm-2" style="width: 250px;">

            <ul id="main-nav" class="nav nav-pills nav-stacked" style="">

                <li>
                    <a href="${rpath}/indexServlet?method=manageSwim&&swimpool_id=1" class="list-group-item active">
                        <i class="glyphicon glyphicon-list-alt"></i>
                        游泳馆信息管理
                    </a>
                </li>
                <li>
                    <a href="${rpath}/productServlet?method=queryProductBack&&pageNum=1" class="nav-pills nav-stacked">
                        <i class="glyphicon glyphicon-folder-close"></i>
                        服务管理
                    </a>
                </li>

                <li>
                    <a href="${rpath}/comboServlet?method=queryComboback&&pageNum=1" class="nav-pills nav-stacked">
                        <i class="glyphicon glyphicon-inbox"></i>
                        套餐管理
                    </a>
                </li>

                <li>
                    <a href="${rpath}/indexServlet?method=toChatAdmin" class="nav-pills nav-stacked">
                        <i class="glyphicon glyphicon-envelope"></i>
                        咨询室
                    </a>
                </li>

                <li>
                    <a href="${rpath}/orderServlet?method=queryOrderBack&pageNum=1" class="nav-pills nav-stacked">
                        <i class="glyphicon glyphicon-shopping-cart"></i>
                        订单管理
                    </a>
                </li>

                <li>
                    <a href="${rpath}/newServlet?method=queryNewBack&&pageNum=1" class="nav-pills nav-stacked">
                        <i class="glyphicon glyphicon-cog"></i>
                        新闻管理
                    </a>
                </li>
                </li>

            </ul>
        </div>

        <!--左边菜单栏-->
        <div class="col-sm-10">
            <ol class="breadcrumb">
                <li >首页</li>
                <li >游泳馆信息管理</li>
            </ol>

            <div class="panel panel-default">
                <div class="panel-heading">
                    婴幼儿游泳馆信息：
                </div>
            </div>
            <!--
                列表展示
            -->
            <div class="table-responsive">
                <table class="table table-striped ">
                    <thead>
                    <tr>
                        <th style="width: 5%">游泳馆编号</th>
                        <th style="width: 10%">游泳馆名称</th>
                        <th style="width: 15%">游泳馆地址</th>
                        <th style="width: 10%;">上午营业时间</th>
                        <th style="width: 10%">上午休业时间</th>
                        <th style="width: 10%">下午营业时间</th>
                        <th style="width: 10%">下午休业时间</th>
                        <th style="width: 10%">营业状态</th>
                        <th style="width: 10%">操作</th>
                    </tr>
                    </thead>
                    <tbody>

                                <tr>
                                    <td>${swimPool.swimPool_id}</td>
                                    <td>${swimPool.swimPool_Name}</td>
                                    <td>${swimPool.swimPool_Address}</td>
                                    <td>${swimPool.morningWorkingDate}</td>
                                    <td>${swimPool.morningBreakingDate}</td>
                                    <td>${swimPool.afternoonWorkingDate}</td>
                                    <td>${swimPool.afternoonBreakingDate}</td>
                                    <td>
                                        <c:if test="${swimPool.status eq '0'}">
                                            <button type="button" class="btn btn-warning">休业中</button>
                                        </c:if>
                                        <c:if test="${swimPool.status eq '1'}">
                                            <button type="button" class="btn btn-success">正在营业</button>
                                        </c:if>
                                    </td>
                                    <td>
                                        <div class="btn-group">
                                            <button id="updateSwimpool" class="btn btn-primary" >修改</button>
                                        </div>
                                    </td>
                                </tr>

                    </tbody>
                </table>
            </div>


        </div>
    </div>
</div>

</body>
</html>








