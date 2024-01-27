package com.ruoyi.eng.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.eng.domain.Message;
import com.ruoyi.eng.mapper.MessageMapper;
import com.ruoyi.eng.service.IMessageService;
import com.ruoyi.system.service.ISysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 留言Service业务层处理
 *
 * @author 30ENG
 * @date 2024-01-10
 */
@Service
public class MessageServiceImpl extends ServiceImpl<MessageMapper, Message> implements IMessageService {
    @Autowired
    private MessageMapper messageMapper;
    @Autowired
    private ISysUserService sysUserService;

    /**
     * 查询留言
     *
     * @param id 留言主键
     * @return 留言
     */
    @Override
    public Message selectMessageById(Long id) {
        return messageMapper.selectMessageById(id);
    }

    /**
     * 查询留言列表
     *
     * @param message 留言
     * @return 留言
     */
    @Override
    public List<Message> selectMessageList(Message message) {
        List<Message> messages = messageMapper.selectMessageList(message);
        messages.forEach(item -> {
            item.setNickName(sysUserService.selectUserById(item.getUserId()).getNickName());
        });
        return messages;
    }

    /**
     * 新增留言
     *
     * @param message 留言
     * @return 结果
     */
    @Override
    public int insertMessage(Message message) {
        message.setCreateTime(DateUtils.getNowDate());
        return messageMapper.insertMessage(message);
    }

    /**
     * 修改留言
     *
     * @param message 留言
     * @return 结果
     */
    @Override
    public int updateMessage(Message message) {
        message.setUpdateTime(DateUtils.getNowDate());
        return messageMapper.updateMessage(message);
    }

    /**
     * 批量删除留言
     *
     * @param ids 需要删除的留言主键
     * @return 结果
     */
    @Override
    public int deleteMessageByIds(Long[] ids) {
        return messageMapper.deleteMessageByIds(ids);
    }

    /**
     * 删除留言信息
     *
     * @param id 留言主键
     * @return 结果
     */
    @Override
    public int deleteMessageById(Long id) {
        return messageMapper.deleteMessageById(id);
    }
}
