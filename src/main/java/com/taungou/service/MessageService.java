package com.taungou.service;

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
}
