package com.taungou.constant;

public class Constants {
    
    public static final int PAGE_SIZE = 10;
    public static final int DEFAULT_PAGE_NUM = 1;
    
    public static class OrderStatus {
        public static final int PENDING = 0;
        public static final int PAID = 1;
        public static final int COMPLETED = 2;
        public static final int CANCELLED = 3;
        
        public static String getStatusName(int status) {
            switch (status) {
                case PENDING: return "待支付";
                case PAID: return "已支付";
                case COMPLETED: return "已完成";
                case CANCELLED: return "已取消";
                default: return "未知状态";
            }
        }
    }
    
    public static class UserRole {
        public static final int USER = 0;
        public static final int MERCHANT = 1;
        public static final int ADMIN = 2;
        
        public static String getRoleName(int role) {
            switch (role) {
                case USER: return "普通用户";
                case MERCHANT: return "商家";
                case ADMIN: return "管理员";
                default: return "未知角色";
            }
        }
    }
    
    public static class UserStatus {
        public static final int NORMAL = 0;
        public static final int DISABLED = 1;
        
        public static String getStatusName(int status) {
            return status == NORMAL ? "正常" : "禁用";
        }
    }
    
    public static class ProductStatus {
        public static final int PENDING = 0;
        public static final int ACTIVE = 1;
        public static final int DISABLED = 2;
        public static final int REJECTED = 3;
        
        public static String getStatusName(int status) {
            switch (status) {
                case PENDING: return "待审核";
                case ACTIVE: return "上架中";
                case DISABLED: return "已下架";
                case REJECTED: return "审核拒绝";
                default: return "未知状态";
            }
        }
    }
    
    public static class MerchantStatus {
        public static final int PENDING = 0;
        public static final int APPROVED = 1;
        public static final int REJECTED = 2;
        
        public static String getStatusName(int status) {
            switch (status) {
                case PENDING: return "待审核";
                case APPROVED: return "已通过";
                case REJECTED: return "已拒绝";
                default: return "未知状态";
            }
        }
    }
}
