 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/>
    </jsp:include>
<link rel="stylesheet" href="styles/base.css">

<!-- start the middle column -->


	<div class="page-header">
		<h1>管理员登录</h1>
		<p>请输入你的用户名和密码：</p>
	</div>
	<div class="container">
        <form class="login-form" action="j_security_check" method="post">
            <div class="form-group">
                <label for="username">用户名</label>
                <div class="input-with-icon">
                    <i class="fas fa-user"></i>
                    <input type="text" name="j_username" id="username" >
                </div>
            </div>
            
            <div class="form-group">
                <label for="password">密码</label>
                <div class="input-with-icon">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="j_password" id="password" >
                </div>
            </div>
            </form>
            <input type="submit" value="登 录">
</div>

<!-- end the middle column -->

<jsp:include page="/common/footer.jsp" />