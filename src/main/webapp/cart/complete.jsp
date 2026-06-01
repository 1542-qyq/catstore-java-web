<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>   
    <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/> </jsp:include>
<%-- Use the following left column instead after you configure a 
     secure connection as described in chapter 15.
<jsp:include page="/includes/column_left_all_absolute.jsp" />
--%>

<!-- begin middle column -->
<!DOCTYPE html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>A special cat store</title>
    <%-- 主样式 --%>
    <link rel="stylesheet" href="webapp/styles/main1.css">
</head>
<body>

<div class="shell">
        <div class="title">
            <h2>A special cat store</h2>
        </div>
      
        <div class="content">
            <h1>感谢您， ${user.firstName}</h1>
            <span><p>您的订单已提交。我们将立即开始处理您的订单。如果您对订单有任何疑问，请随时通过以下方式联系我们：
<a href="mailto:${custServEmail}">${custServEmail}</a></p>
</span>
        </div>
        
    </div>

<!-- end middle column -->
   <jsp:include page="/common/footer.jsp" />
   </body>
   </html>
