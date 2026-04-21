package com.taungou.service;

import com.taungou.constant.Constants;
import com.taungou.constant.PageResult;
import com.taungou.dao.MessageDao;
import com.taungou.dao.MessageDaoImpl;
import com.taungou.entity.Message;
import java.util.List;

public class MessageService {
    private MessageDao messageDao = new MessageDaoImpl();

    public boolean addMessage(Message message) {
        if (message.getContent() == null || message.getContent().trim().isEmpty()) {
            return false;
        }
        return messageDao.addMessage(message);
    }

    public List<Message> findAll() {
        return messageDao.findAll();
    }

    public boolean delete(int id) {
        return messageDao.delete(id);
    }
    
    public PageResult<Message> findAllWithPage(int pageNum, int pageSize) {
        if (pageNum < 1) {
            pageNum = Constants.DEFAULT_PAGE_NUM;
        }
        if (pageSize < 1) {
            pageSize = Constants.PAGE_SIZE;
        }
        int offset = (pageNum - 1) * pageSize;
        List<Message> messages = messageDao.findAllWithPage(offset, pageSize);
        int totalCount = messageDao.countAll();
        return new PageResult<>(messages, pageNum, pageSize, totalCount);
    }
}
