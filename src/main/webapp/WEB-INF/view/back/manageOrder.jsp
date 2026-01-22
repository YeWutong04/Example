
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

        function changOrderStatus(order_id,flag){
            var orderStatus = ""
            var text = "";
            if(flag == "noOrder"){
                text = "已取消";
                orderStatus = "0";
            }
            //获取select下拉框的value值
            var obj = document.getElementById("payStatus");
            //获取select的下拉索引
            var selectIndex = obj.selectedIndex;
            //获取选中的value值
            var selectValue = obj.options[selectIndex].value;
            //获取搜索框的关键字
            var key = document.getElementById("key").value;

            window.confirm("是否确定将订单编号为："+order_id+" 的订单的订单状态变更为："+"已取消")
            {
                window.location = "${rpath}/orderServlet?method=updateOrderStatus&&order_id="+order_id+"&&orderStatus="+orderStatus+"&&payStatus="+selectValue+"&&pageNum="+'${pageUtils.pageNum}'+"&key="+key;

            }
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
                    <a href="${rpath}/orderServlet?method=queryOrderBack&pageNum=1" class="list-group-item active">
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
                <li class="active">订单管理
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
                                <input type="text" class="form-control" id="key" name="key" placeholder="请输入订单编号" value="${key}"/>
                            </div>
                            <div class="form-group">
                                <label >状态</label>
                                <%--onchange="selectValue(this)--%>
                                <select class="form-control" name="payStatus" id="payStatus">
                                    <option value="">支付状态</option>
                                    <option value="0" <c:if test="${payStatus eq '0'}">selected="selected"</c:if>>未支付</option>
                                    <option value="1" <c:if test="${payStatus eq '1'}">selected="selected"</c:if>>已支付</option>
                                </select>
                            </div>
                            <input type="text" name="method" value="queryOrderBack" hidden>
                            <input type="text" name="pageNum" value="1" hidden>
                            <div class="form-group">
                                <button type="submit" class="btn btn-default">开始搜索</button>
                            </div>
                        </div>
                    </form>

                </div>
            </div>
            <!--
                列表展示
            -->
            <div class="table-responsive">
                <table class="table table-hover table-bordered table-striped">
                    <c:forEach var="orders" items="${pageUtils.list}">
                        <thead>
                        <tr style="background-color: #1E9FFF">
                            <th style="width: 20%">订单号</th>
                            <th style="width: 10%">购买人账号</th>
                            <th style="width: 10%">订单状态</th>
                            <th style="width: 10%">支付状态</th>
                            <th style="width: 10%">订单金额</th>
                            <th style="width: 20%">下单时间</th>
                            <th style="width: 20%">操作</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr>
                            <td>${orders.order_id}</td>
                            <td>${orders.user_id}</td>
                            <td>
                                <c:if test="${orders.orderStatus eq '0'}">
                                    <button type="button" class="btn btn-danger">已取消</button>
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
                                    <c:if test="${orders.orderStatus eq '1'}">
                                        <c:if test="${orders.payStatus eq '0'}">
                                            <button type="button" class="btn btn-danger" onclick="changOrderStatus('${orders.order_id}','noOrder')">取消订单</button>
                                        </c:if>
                                    </c:if>
                            </td>
                        </tr>
                        </tbody>

                        <thead >
                        <tr>
                            <th style="width: 20%">套餐编号</th>
                            <th style="width: 10%">图片</th>
                            <th style="width: 10%">名称</th>
                            <th style="width: 10%">原价</th>
                            <th style="width: 10%">优惠价</th>
                            <th style="width: 20%">数量</th>
                            <th style="width: 20%">上架日期</th>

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
                            <td>×1</td>
                            <td>${orders.combo.addDate}</td>
                        </tr>

                        </tbody>
                    </c:forEach>

                </table>
            </div>

            <div class="col-md-4">
                <ul class="pagination">
                    <li><a>共有${pageUtils.totalRecord}份订单，共${pageUtils.totalPage }页，当前为第${pageUtils.pageNum}页</a></li>
                </ul>
            </div>
            <div class="col-md-4">
                <div class="text-center">
                    <ul class="pagination">
                        <%--如果当前页为第一页时，就没有上一页这个超链接显示 --%>

                        <c:if test="${pageUtils.pageNum > 1 && pageUtils.pageNum <= pageUtils.totalPage}">
                            <li><a href="${rpath}/orderServlet?method=queryOrderBack&&pageNum=${pageUtils.pageNum-1}&&key=${key}&&payStatus=${paySstatus}">上一页</a></li>
                        </c:if>
                        <c:if test="${pageUtils.pageNum == 1 && pageUtils.pageNum != pageUtils.totalPage}">
                            <li ><a href="">&nbsp首&nbsp&nbsp页&nbsp</a></li>
                        </c:if>
                        <c:forEach begin="${pageUtils.start}" end="${pageUtils.end}" step="1" var="i">
                            <c:if test="${pageUtils.pageNum == i}">
                                <li class="active"><a href="${rpath}/orderServlet?method=queryOrderBack&&pageNum=${i}&&key=${key}&&payStatus=${paySstatus}">${i}</a></li>
                            </c:if>
                            <c:if test="${pageUtils.pageNum != i}">
                                <li><a href="${rpath}/orderServlet?method=queryOrderBack&&pageNum=${i}&&key=${key}&&payStatus=${paySstatus}">${i}</a></li>
                            </c:if>
                        </c:forEach>
                        <c:if test="${pageUtils.pageNum >= 1 && pageUtils.pageNum < pageUtils.totalPage}">
                            <li><a href="${rpath}/orderServlet?method=queryOrderBack&&pageNum=${pageUtils.pageNum+1}&&key=${key}&&payStatus=${paySstatus}">下一页</a></li>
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

</body>
</html>








