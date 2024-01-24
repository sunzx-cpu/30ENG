package com.ruoyi;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.test.context.junit4.SpringRunner;

@RunWith(SpringRunner.class)
@SpringBootTest
public class sendEmailTest {

    @Autowired
    private JavaMailSender javaMailSender;
    @Value("${spring.mail.username}")
    private String toMail;


    @Test
    public void send(){
        SimpleMailMessage mailMessage = new SimpleMailMessage();
        //设置发送人
        mailMessage.setFrom("孙先生<1074237988@qq.com>");
        //邮件主题
        mailMessage.setSubject("测试测试");
        //邮件内容：普通文件无法解析html标签
        mailMessage.setText("<h1>测试报价测试报价</h1>");
        //收件人
        mailMessage.setTo(toMail);
        //发送邮件
        javaMailSender.send(mailMessage);
    }
}
