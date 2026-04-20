package com.taungou.util;

import java.math.BigDecimal;
import java.util.regex.Pattern;

public class SecurityUtil {
    
    private static final Pattern HTML_PATTERN = Pattern.compile("<[^>]*>");
    private static final Pattern SCRIPT_PATTERN = Pattern.compile("<script.*?>.*?</script>", Pattern.CASE_INSENSITIVE | Pattern.DOTALL);
    private static final Pattern EVENT_PATTERN = Pattern.compile("on\\w+\\s*=", Pattern.CASE_INSENSITIVE);
    private static final Pattern JAVASCRIPT_PATTERN = Pattern.compile("javascript:", Pattern.CASE_INSENSITIVE);
    
    public static String escapeHtml(String input) {
        if (input == null) {
            return "";
        }
        
        String result = SCRIPT_PATTERN.matcher(input).replaceAll("");
        result = EVENT_PATTERN.matcher(result).replaceAll("");
        result = JAVASCRIPT_PATTERN.matcher(result).replaceAll("");
        
        StringBuilder sb = new StringBuilder();
        for (char c : result.toCharArray()) {
            switch (c) {
                case '<':
                    sb.append("&lt;");
                    break;
                case '>':
                    sb.append("&gt;");
                    break;
                case '"':
                    sb.append("&quot;");
                    break;
                case '\'':
                    sb.append("&#39;");
                    break;
                case '&':
                    sb.append("&amp;");
                    break;
                case '/':
                    sb.append("&#47;");
                    break;
                case '\\':
                    sb.append("&#92;");
                    break;
                default:
                    if (c > 127) {
                        sb.append("&#").append((int) c).append(";");
                    } else {
                        sb.append(c);
                    }
            }
        }
        return sb.toString();
    }
    
    public static String escapeJavaScript(String input) {
        if (input == null) {
            return "";
        }
        
        String result = input.replace("\\", "\\\\");
        result = result.replace("'", "\\'");
        result = result.replace("\"", "\\\"");
        result = result.replace("\n", "\\n");
        result = result.replace("\r", "\\r");
        result = result.replace("\t", "\\t");
        result = result.replace("\0", "\\0");
        
        result = SCRIPT_PATTERN.matcher(result).replaceAll("");
        
        return result;
    }
    
    public static String escapeUrl(String input) {
        if (input == null) {
            return "";
        }
        
        String result = input;
        result = result.replace("'", "");
        result = result.replace("\"", "");
        result = result.replace("<", "");
        result = result.replace(">", "");
        
        return result;
    }
    
    public static String sanitizeKeyword(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return "";
        }
        
        String result = keyword.trim();
        
        result = result.replaceAll("[<>\"'\\]\\[]", "");
        
        result = SCRIPT_PATTERN.matcher(result).replaceAll("");
        result = EVENT_PATTERN.matcher(result).replaceAll("");
        result = JAVASCRIPT_PATTERN.matcher(result).replaceAll("");
        
        if (result.length() > 50) {
            result = result.substring(0, 50);
        }
        
        return result;
    }
    
    public static String escapeHtmlForTag(String input) {
        if (input == null) {
            return "";
        }
        
        return input
                .replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
    
    public static BigDecimal calculateDiscount(BigDecimal price, BigDecimal originalPrice) {
        if (price == null) {
            return BigDecimal.ZERO;
        }
        if (originalPrice == null || originalPrice.compareTo(BigDecimal.ZERO) == 0) {
            return BigDecimal.ZERO;
        }
        if (price.compareTo(originalPrice) >= 0) {
            return BigDecimal.ZERO;
        }
        
        try {
            BigDecimal one = new BigDecimal("1");
            BigDecimal ten = new BigDecimal("10");
            return one.subtract(price.divide(originalPrice, 4, BigDecimal.ROUND_HALF_UP)).multiply(ten);
        } catch (ArithmeticException e) {
            return BigDecimal.ZERO;
        }
    }
    
    public static boolean isValidDiscount(BigDecimal price, BigDecimal originalPrice) {
        if (price == null || originalPrice == null) {
            return false;
        }
        if (originalPrice.compareTo(BigDecimal.ZERO) == 0) {
            return false;
        }
        if (price.compareTo(originalPrice) >= 0) {
            return false;
        }
        
        BigDecimal discount = calculateDiscount(price, originalPrice);
        return discount.compareTo(new BigDecimal("3")) >= 0;
    }
    
    public static String safeHtml(Object obj) {
        if (obj == null) {
            return "";
        }
        return escapeHtml(obj.toString());
    }
    
    public static String safeJs(Object obj) {
        if (obj == null) {
            return "";
        }
        return escapeJavaScript(obj.toString());
    }
    
    public static String safeUrl(Object obj) {
        if (obj == null) {
            return "";
        }
        return escapeUrl(obj.toString());
    }
}
