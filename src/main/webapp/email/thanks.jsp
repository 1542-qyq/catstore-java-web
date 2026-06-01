<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html >
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>猫咪专卖店 - 感谢成为会员</title>
    <link rel="stylesheet" href="webapp/styles/thanks.css">
    <jsp:include page="/WEB-INF/jsp/common/common-styles.jsp"/>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="floating-elements">
        <div></div>
        <div></div>
        <div></div>
        <div></div>
    </div>
    
    <div class="thank-you-container">
        <div class="thank-header">
            <h1>猫咪专卖店</h1>
            <p>专为猫咪爱好者设计的购物天堂</p>
        </div>
        
        <div class="cat-icon bounce">
            <i class="fas fa-cat"></i>
        </div>
        
        <div class="thank-content">
            <section>   
			 <h2>感谢您成为会员！</h2>
			 <p>以下是你输入的信息:</p>
			
			<label  class="no_pad_top">Email</label>
			<span>${user.email}</span><br>
			<label class="no_pad_top">First Name</label>
			<span>${user.firstName}</span><br>
			<label class="no_pad_top">Last Name</label>
			<span>${user.lastName}</span><br>
			
			</section>
            <p>尊敬的会员，感谢您选择加入猫咪专卖店的大家庭！您的支持是对我们最大的鼓励。</p>
            
            <div class="thank-benefits">
                <h3><i class="fas fa-paw"></i> 会员专属权益</h3>
                <ul>
                    <li><i class="fas fa-check-circle"></i> 新会员专属礼包与优惠券</li>
                    <li><i class="fas fa-check-circle"></i> 每笔消费可享9折优惠</li>
                    <li><i class="fas fa-check-circle"></i> 每月专属会员日活动</li>
                    <li><i class="fas fa-check-circle"></i> 新品优先体验与购买权</li>
                    <li><i class="fas fa-check-circle"></i> 生日惊喜好礼与专享优惠</li>
                </ul>
            </div>
            
            <div class="paw-prints">
                <div class="paw"></div>
                <div class="paw"></div>
                <div class="paw"></div>
            </div>
            
            <div class="action-buttons">
                <a href="main/webapp/index1.jsp" class="btn btn-primary"><i class="fas fa-shopping-cart"></i> 立即购物</a>
                <a href="#" class="btn btn-outline"><i class="fas fa-user-circle"></i> 查看会员中心</a>
            </div>
            
            <div class="countdown">
                <i class="fas fa-hourglass-half"></i> 将在 <span id="countdown-number">8</span> 秒后自动跳转...
            </div>
        </div>
    </div>
    
    <script>
        // 倒计时自动跳转
        let countdown = 8;
        const countdownElement = document.getElementById('countdown-number');
        const countdownInterval = setInterval(() => {
            countdown--;
            countdownElement.textContent = countdown;
            
            if(countdown <= 0) {
                clearInterval(countdownInterval);
                // 实际应用中这里应该是跳转到首页的逻辑
                alert('自动跳转到首页（实际应用为页面跳转）');
            }
        }, 1000);
        
        // 关闭弹窗按钮事件（示例）
        document.addEventListener('click', function(e) {
            if(e.target.classList.contains('btn-outline')) {
                // 点击关闭按钮关闭弹窗，实际应用中可根据需求调整
                alert('关闭弹窗并显示主页面内容');
            }
        });
    </script>
</body>
</html>