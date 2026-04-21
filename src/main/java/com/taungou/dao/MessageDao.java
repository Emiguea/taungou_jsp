package com.taungou.dao;

import com.taungou.entity.Message;
import java.util.List;

public interface MessageDao {
    boolean addMessage(Message message);
    List<Message> findAll();
    boolean delete(int id);
    
    int countAll();
    List<Message> findAllWithPage(int offset, int pageSize);
}
