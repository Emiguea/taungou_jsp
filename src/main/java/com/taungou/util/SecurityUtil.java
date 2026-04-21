package com.taungou.util;

import java.math.BigDecimal;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;
import java.util.regex.Pattern;

public final class SecurityUtil {
    
    private static final Set<String> SAFE_URL_PROTOCOLS = new HashSet<>(Arrays.asList(
        "http", "https", "ftp", "mailto", "tel"
    ));
    
    private static final Set<String> SAFE_IMAGE_PROTOCOLS = new HashSet<>(Arrays.asList(
        "http", "https", "data"
    ));
    
    private static final Pattern HTML_TAG_PATTERN = Pattern.compile("<[^>]*>");
    private static final Pattern MULTIPLE_SPACES = Pattern.compile("\\s+");
    
    private SecurityUtil() {
        throw new AssertionError("No SecurityUtil instances for you!");
    }
    
    public static String escapeHtml(String input) {
        if (input == null || input.isEmpty()) {
            return "";
        }
        
        StringBuilder sb = new StringBuilder(input.length() + 16);
        for (int i = 0; i < input.length(); i++) {
            char c = input.charAt(i);
            switch (c) {
                case '&':
                    sb.append("&amp;");
                    break;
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
                case '\\':
                    sb.append("&#92;");
                    break;
                case '/':
                    sb.append("&#47;");
                    break;
                default:
                    if (c < 32 && c != '\t' && c != '\n' && c != '\r') {
                        sb.append("&#").append((int) c).append(";");
                    } else {
                        sb.append(c);
                    }
            }
        }
        return sb.toString();
    }
    
    public static String escapeHtmlAttribute(String input) {
        if (input == null || input.isEmpty()) {
            return "";
        }
        
        StringBuilder sb = new StringBuilder(input.length() + 16);
        for (int i = 0; i < input.length(); i++) {
            char c = input.charAt(i);
            switch (c) {
                case '&':
                    sb.append("&amp;");
                    break;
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
                case '\\':
                    sb.append("&#92;");
                    break;
                case '/':
                    sb.append("&#47;");
                    break;
                case '=':
                    sb.append("&#61;");
                    break;
                case '`':
                    sb.append("&#96;");
                    break;
                default:
                    if (c < 32 && c != '\t') {
                        sb.append("&#").append((int) c).append(";");
                    } else {
                        sb.append(c);
                    }
            }
        }
        return sb.toString();
    }
    
    public static String escapeJavaScript(String input) {
        if (input == null || input.isEmpty()) {
            return "";
        }
        
        StringBuilder sb = new StringBuilder(input.length() + 16);
        for (int i = 0; i < input.length(); i++) {
            char c = input.charAt(i);
            switch (c) {
                case '\\':
                    sb.append("\\\\");
                    break;
                case '\'':
                    sb.append("\\'");
                    break;
                case '"':
                    sb.append("\\\"");
                    break;
                case '\n':
                    sb.append("\\n");
                    break;
                case '\r':
                    sb.append("\\r");
                    break;
                case '\t':
                    sb.append("\\t");
                    break;
                case '\b':
                    sb.append("\\b");
                    break;
                case '\f':
                    sb.append("\\f");
                    break;
                case '/':
                    sb.append("\\/");
                    break;
                case '<':
                    sb.append("\\x3c");
                    break;
                case '>':
                    sb.append("\\x3e");
                    break;
                case '&':
                    sb.append("\\x26");
                    break;
                case '=':
                    sb.append("\\x3d");
                    break;
                case '`':
                    sb.append("\\x60");
                    break;
                default:
                    if (c < 32) {
                        sb.append("\\x").append(String.format("%02x", (int) c));
                    } else if (c > 127) {
                        sb.append("\\u").append(String.format("%04x", (int) c));
                    } else {
                        sb.append(c);
                    }
            }
        }
        return sb.toString();
    }
    
    public static String sanitizeUrl(String url) {
        return sanitizeUrl(url, SAFE_URL_PROTOCOLS);
    }
    
    public static String sanitizeImageUrl(String url) {
        return sanitizeUrl(url, SAFE_IMAGE_PROTOCOLS);
    }
    
    private static String sanitizeUrl(String url, Set<String> allowedProtocols) {
        if (url == null || url.isEmpty()) {
            return "";
        }
        
        String trimmedUrl = url.trim();
        if (trimmedUrl.isEmpty()) {
            return "";
        }
        
        if (trimmedUrl.startsWith("/") || trimmedUrl.startsWith("./") || trimmedUrl.startsWith("../")) {
            return escapeHtmlAttribute(trimmedUrl);
        }
        
        int colonIndex = trimmedUrl.indexOf(':');
        if (colonIndex > 0) {
            String protocol = trimmedUrl.substring(0, colonIndex).toLowerCase();
            
            int slashIndex = trimmedUrl.indexOf('/');
            if (slashIndex > colonIndex + 3) {
                protocol = trimmedUrl.substring(0, colonIndex).toLowerCase();
            }
            
            if (!allowedProtocols.contains(protocol)) {
                return "";
            }
        } else {
            return escapeHtmlAttribute(trimmedUrl);
        }
        
        return escapeHtmlAttribute(trimmedUrl);
    }
    
    public static String sanitizeKeyword(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return "";
        }
        
        String result = keyword.trim();
        
        result = MULTIPLE_SPACES.matcher(result).replaceAll(" ");
        
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < result.length(); i++) {
            char c = result.charAt(i);
            if (Character.isLetterOrDigit(c) 
                    || c == ' ' 
                    || c == '-' 
                    || c == '_' 
                    || c == '.'
                    || c == ','
                    || c == '('
                    || c == ')'
                    || c == '['
                    || c == ']'
                    || (c >= 0x4E00 && c <= 0x9FFF)) {
                sb.append(c);
            }
        }
        
        result = sb.toString();
        
        if (result.length() > 50) {
            result = result.substring(0, 50);
        }
        
        return result;
    }
    
    public static String stripHtml(String input) {
        if (input == null || input.isEmpty()) {
            return "";
        }
        
        String result = HTML_TAG_PATTERN.matcher(input).replaceAll("");
        
        result = result
                .replace("&nbsp;", " ")
                .replace("&amp;", "&")
                .replace("&lt;", "<")
                .replace("&gt;", ">")
                .replace("&quot;", "\"")
                .replace("&#39;", "'");
        
        return MULTIPLE_SPACES.matcher(result).replaceAll(" ").trim();
    }
    
    public static String escapeForJson(String input) {
        if (input == null || input.isEmpty()) {
            return "";
        }
        
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < input.length(); i++) {
            char c = input.charAt(i);
            switch (c) {
                case '\"':
                    sb.append("\\\"");
                    break;
                case '\\':
                    sb.append("\\\\");
                    break;
                case '/':
                    sb.append("\\/");
                    break;
                case '\b':
                    sb.append("\\b");
                    break;
                case '\f':
                    sb.append("\\f");
                    break;
                case '\n':
                    sb.append("\\n");
                    break;
                case '\r':
                    sb.append("\\r");
                    break;
                case '\t':
                    sb.append("\\t");
                    break;
                default:
                    if (c < 32) {
                        sb.append("\\u").append(String.format("%04x", (int) c));
                    } else {
                        sb.append(c);
                    }
            }
        }
        return sb.toString();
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
        return sanitizeUrl(obj.toString());
    }
    
    public static String safeAttr(Object obj) {
        if (obj == null) {
            return "";
        }
        return escapeHtmlAttribute(obj.toString());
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
        if (price.compareTo(BigDecimal.ZERO) < 0) {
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
        if (price.compareTo(BigDecimal.ZERO) < 0) {
            return false;
        }
        
        BigDecimal discount = calculateDiscount(price, originalPrice);
        return discount.compareTo(new BigDecimal("3")) >= 0;
    }
    
    public static String truncate(String input, int maxLength) {
        if (input == null || input.isEmpty()) {
            return "";
        }
        if (maxLength <= 0) {
            return "";
        }
        if (input.length() <= maxLength) {
            return input;
        }
        return input.substring(0, maxLength);
    }
    
    public static boolean isSafeUrlProtocol(String url) {
        if (url == null || url.trim().isEmpty()) {
            return false;
        }
        
        String trimmed = url.trim();
        
        if (trimmed.startsWith("/") || trimmed.startsWith("./") || trimmed.startsWith("../")) {
            return true;
        }
        
        int colonIndex = trimmed.indexOf(':');
        if (colonIndex <= 0) {
            return true;
        }
        
        String protocol = trimmed.substring(0, colonIndex).toLowerCase();
        return SAFE_URL_PROTOCOLS.contains(protocol);
    }
}
