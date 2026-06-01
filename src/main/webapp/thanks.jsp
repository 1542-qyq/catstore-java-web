<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html >
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>猫咪专卖店 - 感谢成为会员</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            position: relative;
            overflow: hidden;
        }
        
        /* 背景漂浮元素 */
        .floating-elements {
            position: absolute;
            width: 100%;
            height: 100%;
            top: 0;
            left: 0;
            overflow: hidden;
            z-index: 1;
        }
        
        .floating-elements div {
            position: absolute;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
        }
        
        .floating-elements div:nth-child(1) {
            width: 300px;
            height: 300px;
            top: -100px;
            right: -50px;
        }
        
        .floating-elements div:nth-child(2) {
            width: 200px;
            height: 200px;
            top: 50%;
            left: 15%;
        }
        
        .floating-elements div:nth-child(3) {
            width: 150px;
            height: 150px;
            bottom: 10%;
            right: 25%;
        }
        
        .floating-elements div:nth-child(4) {
            width: 100px;
            height: 100px;
            top: 70%;
            left: 70%;
        }
        
        .thank-you-container {
            position: relative;
            z-index: 2;
            background-color: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(255, 140, 105, 0.3);
            overflow: hidden;
            width: 90%;
            max-width: 600px;
            animation: appear 0.8s ease-out;
            transform-origin: center;
        }
        
        .thank-header {
            background: linear-gradient(45deg, #ff9966, #ff5e62);
            padding: 25px 30px;
            text-align: center;
            position: relative;
        }
        
        .thank-header h1 {
            color: white;
            font-size: 2.3rem;
            margin-bottom: 10px;
            text-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        .thank-header p {
            color: rgba(255, 255, 255, 0.9);
            font-size: 1.1rem;
        }
        
        .cat-icon {
            width: 80px;
            height: 80px;
            background-color: #ffecd2;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: -40px auto 20px;
            position: relative;
            z-index: 3;
            box-shadow: 0 5px 15px rgba(255, 96, 80, 0.3);
        }
        
        .cat-icon i {
            font-size: 3rem;
            color: #ff6b45;
        }
        
        .thank-content {
            padding: 40px 50px;
            text-align: center;
        }
        
        .thank-content h2 {
            color: #ff6b45;
            font-size: 2rem;
            margin-bottom: 20px;
        }
        
        .thank-content p {
            color: #5c5c5c;
            font-size: 1.15rem;
            line-height: 1.7;
            margin-bottom: 25px;
        }
        
        .thank-benefits {
            background-color: #fff8f0;
            border-radius: 15px;
            padding: 20px;
            margin: 25px 0;
        }
        
        .thank-benefits h3 {
            color: #ff6b45;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        
        .thank-benefits ul {
            list-style: none;
            padding: 0;
            margin: 0 auto;
            max-width: 80%;
        }
        
        .thank-benefits li {
            text-align: left;
            padding: 10px 0;
            display: flex;
            align-items: center;
            color: #5c5c5c;
        }
        
        .thank-benefits li i {
            color: #ff9966;
            margin-right: 10px;
            font-size: 1.2rem;
        }
        
        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
        }
        
        .btn {
            padding: 12px 28px;
            border: none;
            border-radius: 50px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            outline: none;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-primary {
            background: linear-gradient(to right, #ff9966, #ff5e62);
            color: white;
            box-shadow: 0 4px 15px rgba(255, 94, 98, 0.4);
        }
        
        .btn-outline {
            background: transparent;
            color: #ff5e62;
            border: 2px solid #ff5e62;
        }
        
        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(255, 94, 98, 0.5);
        }
        
        .paw-prints {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin: 30px 0;
        }
        
        .paw {
            width: 35px;
            height: 30px;
            position: relative;
        }
        
        .paw::before {
            content: "";
            position: absolute;
            width: 20px;
            height: 20px;
            background: #ff9e6d;
            border-radius: 50%;
        }
        
        .paw::after {
            content: "";
            position: absolute;
            bottom: 0;
            width: 35px;
            height: 25px;
            background: #ff9e6d;
            border-radius: 50% 50% 50% 50% / 30% 30% 70% 70%;
            clip-path: polygon(0 0, 100% 0, 100% 75%, 80% 75%, 70% 100%, 30% 100%, 20% 75%, 0 75%);
        }
        
        .countdown {
            margin-top: 10px;
            font-size: 0.9rem;
            color: #ff6b45;
            font-weight: 500;
        }
        
        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }
        
        @keyframes appear {
            0% {
                transform: scale(0.8);
                opacity: 0;
            }
            100% {
                transform: scale(1);
                opacity: 1;
            }
        }
        
        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {transform: translateY(0);}
            40% {transform: translateY(-20px);}
            60% {transform: translateY(-10px);}
        }
        
        .bounce {
            animation: bounce 2s ease 1s infinite;
        }
        
        @media (max-width: 768px) {
            .thank-content {
                padding: 30px 20px;
            }
            
            .thank-header h1 {
                font-size: 1.8rem;
            }
            
            .action-buttons {
                flex-direction: column;
                gap: 15px;
            }
            
            .btn {
                width: 100%;
                justify-content: center;
            }
        }
        
        @media (max-width: 480px) {
            .thank-header {
                padding: 20px 15px;
            }
            
            .thank-header h1 {
                font-size: 1.6rem;
            }
            
            .thank-content h2 {
                font-size: 1.7rem;
            }
            
            .cat-icon {
                width: 70px;
                height: 70px;
                margin-top: -35px;
            }
            
            .cat-icon i {
                font-size: 2.5rem;
            }
            
            .thank-content p {
                font-size: 1rem;
            }
        }
    </style>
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
            <h2>感谢您成为会员！</h2>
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
                <a href="#" class="btn btn-primary"><i class="fas fa-shopping-cart"></i> 立即购物</a>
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