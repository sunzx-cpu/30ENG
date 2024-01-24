package com.ruoyi.eng.threeServer;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

/**
 * 邮箱服务类
 *
 * @author sunzx
 */
@Service
public class EmailService {
    @Autowired
    private JavaMailSender javaMailSender;

    @Value("${spring.mail.username}")
    private String toMail;

    /**
     *
     * @param fromAddress 设置发送人
     * @param subject 邮件主题
     * @param text 邮件内容
     */
    public void sendEmail(String fromAddress, String subject, String text) {
        SimpleMailMessage mailMessage = new SimpleMailMessage();
        //设置发送人
        mailMessage.setFrom(fromAddress);
        //邮件主题
        mailMessage.setSubject(subject);
        //邮件内容：普通文件无法解析html标签
        mailMessage.setText(text);
        //收件人
        mailMessage.setTo(toMail);
        //发送邮件
        javaMailSender.send(mailMessage);
    }
}
