package com.taungou.constant;

import java.util.List;

public class PageResult<T> {
    private List<T> data;
    private int pageNum;
    private int pageSize;
    private int totalCount;
    private int totalPages;
    private boolean hasPrevious;
    private boolean hasNext;
    private int[] pageNumbers;
    
    public PageResult(List<T> data, int pageNum, int pageSize, int totalCount) {
        this.data = data;
        this.pageNum = pageNum;
        this.pageSize = pageSize;
        this.totalCount = totalCount;
        this.totalPages = (int) Math.ceil((double) totalCount / pageSize);
        this.hasPrevious = pageNum > 1;
        this.hasNext = pageNum < totalPages;
        generatePageNumbers();
    }
    
    private void generatePageNumbers() {
        if (totalPages <= 1) {
            pageNumbers = new int[0];
            return;
        }
        
        int start = Math.max(1, pageNum - 3);
        int end = Math.min(totalPages, pageNum + 3);
        
        if (pageNum <= 4) {
            end = Math.min(totalPages, 7);
        }
        
        if (totalPages - pageNum <= 3) {
            start = Math.max(1, totalPages - 6);
        }
        
        int size = end - start + 1;
        pageNumbers = new int[size];
        for (int i = 0; i < size; i++) {
            pageNumbers[i] = start + i;
        }
    }
    
    public List<T> getData() { return data; }
    public void setData(List<T> data) { this.data = data; }
    
    public int getPageNum() { return pageNum; }
    public void setPageNum(int pageNum) { this.pageNum = pageNum; }
    
    public int getPageSize() { return pageSize; }
    public void setPageSize(int pageSize) { this.pageSize = pageSize; }
    
    public int getTotalCount() { return totalCount; }
    public void setTotalCount(int totalCount) { this.totalCount = totalCount; }
    
    public int getTotalPages() { return totalPages; }
    public void setTotalPages(int totalPages) { this.totalPages = totalPages; }
    
    public boolean isHasPrevious() { return hasPrevious; }
    public void setHasPrevious(boolean hasPrevious) { this.hasPrevious = hasPrevious; }
    
    public boolean isHasNext() { return hasNext; }
    public void setHasNext(boolean hasNext) { this.hasNext = hasNext; }
    
    public int[] getPageNumbers() { return pageNumbers; }
    public void setPageNumbers(int[] pageNumbers) { this.pageNumbers = pageNumbers; }
    
    public int getStartIndex() { return (pageNum - 1) * pageSize + 1; }
    public int getEndIndex() { return Math.min(pageNum * pageSize, totalCount); }
}
