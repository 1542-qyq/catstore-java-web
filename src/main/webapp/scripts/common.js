/**
 *scripts/common.js 
 */
document.addEventListener('DOMContentLoaded', function() {
  // 添加购物车功能
  document.addEventListener('click', function(e) {
    if (e.target.closest('.add-to-cart')) {
      const button = e.target.closest('.add-to-cart');
      const card = button.closest('.horizontal1-card, .horizontal-card');
      
      if (!card) return;
      
      const productName = card.querySelector('.cat-name').textContent;
      const priceElement = card.querySelector('.price');
      const price = priceElement.textContent.trim();
      
      // 更新购物车数量
      const cartCount = document.querySelector('.cart-count');
      let count = parseInt(cartCount.textContent) || 0;
      count++;
      cartCount.textContent = count;
      
      // 显示添加成功消息
      const originalHtml = button.innerHTML;
      const originalBg = button.style.background;
      
      button.innerHTML = '<i class="fas fa-check"></i> 已添加';
      button.style.background = '#28a745';
      button.disabled = true;
      
      // 恢复按钮状态
      setTimeout(() => {
        button.innerHTML = originalHtml;
        button.style.background = originalBg;
        button.disabled = false;
      }, 2000);
      
      // 这里可以添加将商品添加到购物车的逻辑
      console.log(`已添加 ${productName} 到购物车，价格: ${price}`);
    }
  });
  
  // 分类过滤功能
  document.querySelectorAll('.filter-btn').forEach(btn => {
    btn.addEventListener('click', function() {
      document.querySelectorAll('.filter-btn').forEach(b => {
        b.classList.remove('active');
      });
      this.classList.add('active');
      // 实际过滤逻辑可以在这里实现
    });
  });
  
  // 导航栏滚动效果
  window.addEventListener('scroll', function() {
    const nav = document.querySelector('nav');
    if (!nav) return;
    
    if (window.scrollY > 100) {
      nav.style.background = 'rgba(0, 0, 0, 0.95)';
    } else {
      nav.style.background = '#000';
    }
  });
});