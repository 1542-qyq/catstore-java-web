package catstore.business;

import java.math.BigDecimal; //处理大数
import java.util.List;

public class Product {
    private String id; 
    private String name;
    private String description;
    private double price;  // 以适应带有货币符号
    private double originalPrice;  
    private String category;
    private String imageUrl;
    private List<Detail> details;  // 用 List<Detail> 来存储细节
    private String discountTag;
    private boolean isFavorited; 

    
    public Product(String id, String name, String description, double price, double originalPrice, 
                   String category, String imageUrl, List<Detail> details, String discountTag, boolean isFavorited) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.price = price;
        this.originalPrice = originalPrice;
        this.category = category;
        this.imageUrl = imageUrl;
        this.details = details;
        this.discountTag = discountTag;
        this.isFavorited = isFavorited;
    }

    
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public double getPrice() { return price; }
    public void setPrice( double price) { this.price = price; }

    public double getOriginalPrice() { return originalPrice; }
    public void setOriginalPrice( double originalPrice) { this.originalPrice = originalPrice; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public List<Detail> getDetails() { return details; }
    public void setDetails(List<Detail> details) { this.details = details; }

    public String getDiscountTag() { return discountTag; }
    public void setDiscountTag(String discountTag) { this.discountTag = discountTag; }

    public boolean isFavorited() { return isFavorited; }
    public void setFavorited(boolean isFavorited) { this.isFavorited = isFavorited; }
    
    
    // Detail 类，用于存储产品细节
    public static class Detail {
        private String icon;
        private String text;

        public Detail(String icon, String text) {
            this.icon = icon;
            this.text = text;
        }

        public String getIcon() { return icon; }
        public void setIcon(String icon) { this.icon = icon; }

        public String getText() { return text; }
        public void setText(String text) { this.text = text; }
    }
}