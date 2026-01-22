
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
    <title>商品首页</title>
    <!-- Bootstrap core CSS -->
    <link href="${rpath}/resources/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <script src="${rpath}/resources/jquery/jquery.min.js"></script>
    <script src="${rpath}/resources/bootstrap/js/bootstrap.min.js"></script>

    <script type="text/javascript">
        function changStatus(productid,flag){
            var text = "";
            var status;
            if(flag == "up"){
                text = "重新上架";
                status = 0;
            }else if(flag == "down"){
                text = "下架";
                status = 1;
            }else if (flag == "del"){
                text = "删除";
                status = 2;
            }
            //获取select下拉框的value值
            var obj = document.getElementById("status");
            //获取select的下拉索引
            var selectIndex = obj.selectedIndex;
            //获取选中的value值
            var selectValue = obj.options[selectIndex].value;
            //获取搜索框的关键字
            var key = document.getElementById("key").value;

            if(window.confirm("是否确认"+text+"商品编号为"+productid+"的商品？")){
                window.location = "${rpath}/productServlet?method=updateProductStatus&&product_id="+productid+"&&updateStatus="+status+"&&status="+selectValue+"&&pageNum="+'${pageUtils.pageNum}'+"&key="+key;
            }
        }

        function updateproduct(pid){
            window.location = "${rpath}/updateProduct.do?ProductID="+pid+"&Flag="+"1";
        }
    </script>

</head>
<style>
    body{overflow: scroll;}
</style>

<!-- 横幅导航条开始 -->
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
                    <a href="${rpath}/indexServlet?method=manageSwim&&swimpool_id=1" class="nav-pills nav-stacked">
                        <i class="glyphicon glyphicon-list-alt"></i>
                        游泳馆信息管理
                    </a>
                </li>
                <li>
                    <a href="${rpath}/productServlet?method=queryProductBack&&pageNum=1" class="list-group-item active">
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




        <!--右边菜单栏-->
        <div class="col-sm-10">
            <ol class="breadcrumb">
                <li class="active">首页
                </li>
                <li class="active">服务管理
                </li>
            </ol>

            <div class="panel panel-default">
                <div class="panel-heading">
                    搜索
                </div>
                <div class="panel-body">
                    <form role="form" class="form-inline">
                        <div class="col-md-5">
                            <div class="form-group">
                                <label >名称</label>
                                <input type="text" class="form-control" id="key" name="key" placeholder="请输入名称" value="${key}"/>
                            </div>
                            <div class="form-group">
                                <label >状态</label>
                                <%--onchange="selectValue(this)--%>
                                <select class="form-control" name="status" id="status">
                                    <option value="">全部</option>
                                    <option value="0" <c:if test="${status eq '0'}">selected="selected"</c:if>>上架</option>
                                    <option value="1" <c:if test="${status eq '1'}">selected="selected"</c:if>>下架</option>
                                </select>
                            </div>
                            <input type="text" name="method" value="queryProductBack" hidden>
                            <input type="text" name="pageNum" value="1" hidden>
                            <div class="form-group">
                                <button type="submit" class="btn btn-default">开始搜索</button>
                            </div>
                        </div>


                        <div class="col-md-3">
                            <label >上架商品：</label>
                            <button type="button"  class="btn btn-primary" data-toggle="modal" data-target="#myModal">上架</button>
                        </div>

                    </form>

                </div>
            </div>
            <!--
                列表展示
            -->
            <div class="table-responsive">
                <table class="table table-striped ">
                    <thead>
                    <tr>
                        <th style="width: 10%">产品服务编号</th>
                        <th style="width: 10%">商品图片</th>
                        <th style="width: 10%">标题</th>
                        <th style="width: 10%">上架时间</th>
                        <th style="width: 10%">状态</th>
                        <th style="width: 20%">操作</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${pageUtils.list}" var="products">
                        <tr>
                            <td>${products.product_id}</td>
                            <td>
                                <img src="${rpath}/resources/image/product/${products.image}" style="width: auto;height: 100px;" />
                            </td>
                            <td>${products.title}</td>
                            <td>${products.time}</td>
                            <td>
                                <c:if test="${products.status eq '0'}">
                                    <button type="button" class="btn btn-success">上架中</button>
                                </c:if>
                                <c:if test="${products.status eq '1'}">
                                    <button type="button" class="btn btn-warning">已下架</button>
                                </c:if>
                            </td>
                            <td>
                                <div class="btn-group">
                                    <c:if test="${products.status eq '0'}">
                                        <button class="btn btn-warning" onclick="changStatus('${products.product_id}','down')">下架</button>
                                    </c:if>
                                    <c:if test="${products.status eq '1'}">
                                        <button class="btn btn-success" onclick="changStatus('${products.product_id}','up')">上架</button>
                                    </c:if>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>

                    </tbody>
                </table>
            </div>

            <div class="col-md-4">
                <ul class="pagination">
                    <li><a>共有${pageUtils.totalRecord}个服务，共${pageUtils.totalPage }页，当前为第${pageUtils.pageNum}页</a></li>
                </ul>
            </div>
            <div class="col-md-4">
                <div class="text-center">
                    <ul class="pagination">
                        <%--如果当前页为第一页时，就没有上一页这个超链接显示 --%>

                        <c:if test="${pageUtils.pageNum > 1 && pageUtils.pageNum <= pageUtils.totalPage}">
                            <li><a href="${rpath}/productServlet?method=queryProductBack&&pageNum=${pageUtils.pageNum-1}&&key=${key}&&status=${status}">上一页</a></li>
                        </c:if>
                        <c:if test="${pageUtils.pageNum == 1 && pageUtils.pageNum != pageUtils.totalPage}">
                            <li ><a href="">&nbsp首&nbsp&nbsp页&nbsp</a></li>
                        </c:if>
                        <c:forEach begin="${pageUtils.start}" end="${pageUtils.end}" step="1" var="i">
                            <c:if test="${pageUtils.pageNum == i}">
                                <li class="active"><a href="${rpath}/productServlet?method=queryProductBack&&pageNum=${i}&&key=${key}&&status=${status}">${i}</a></li>
                            </c:if>
                            <c:if test="${pageUtils.pageNum != i}">
                                <li><a href="${rpath}/productServlet?method=queryProductBack&&pageNum=${i}&&key=${key}&&status=${status}">${i}</a></li>
                            </c:if>
                        </c:forEach>
                        <c:if test="${pageUtils.pageNum >= 1 && pageUtils.pageNum < pageUtils.totalPage}">
                            <li><a href="${rpath}/productServlet?method=queryProductBack&&pageNum=${pageUtils.pageNum+1}&&key=${key}&&status=${status}">下一页</a></li>
                        </c:if>
                        <c:if test="${pageUtils.pageNum != 1 && pageUtils.pageNum == pageUtils.totalPage}">
                            <li><a href="">&nbsp尾&nbsp&nbsp页&nbsp</a></li>
                        </c:if>
                    </ul>
                </div>
            </div>


            <!-- Modal -->
            <div class="modal fade" id="myModal" tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
                <div class="modal-dialog" role="document">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <h4 class="modal-title" id="myModalLabel">添加产品服务</h4>
                        </div>
                        <div class="modal-body" style="margin: 0 auto">
                            <div style="margin: 0 auto">
                                <form name="productForm" id="from" action="${rpath}/productServlet?" class="form-horizontal" enctype="multipart/form-data" method="post">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">产品服务名称：</label>
                                        <div class="col-sm-4">
                                            <input type="text" required="required" class="form-control" name="title" />
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">商品图片：</label>
                                        <div class="col-sm-4">
                                            <input type="file" required="required" class="form-control" name="image">
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">商品描述：</label>
                                        <div class="col-sm-4">
                                            <textarea type="text" required="required"  style="resize: none;width: 300px;height: 100px;" class="form-control" name="description"></textarea>
                                        </div>
                                    </div>
                                    <input name="method" value="addProduct" hidden>
                                    <input name="key" value="${key}" hidden>
                                    <input name="pageNum" value="${pageUtils.pageNum}" hidden>
                                    <div class="modal-footer">
                                        <button type="button" class="btn btn-default" data-dismiss="modal">取消</button>
                                        <button type="submit" class="btn btn-primary" >确认添加</button>
                                    </div>
                                </form>
                            </div>
                        </div>

                    </div>
                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>








