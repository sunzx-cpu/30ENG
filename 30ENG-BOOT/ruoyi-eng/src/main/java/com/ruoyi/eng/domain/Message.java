package com.ruoyi.eng.domain;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 留言对象 en_message
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@EqualsAndHashCode(callSuper = true)
@Data
@TableName("en_message")
public class Message extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键id */
    private Long id;

    /** 用户id */
    @Excel(name = "用户id")
    private Long userId;
    @TableField(exist = false)
    private String nickName;

    /** 名字 */
    @Excel(name = "名字")
    private String firstName;

    /** 姓 */
    @Excel(name = "姓")
    private String lastName;

    /** 邮箱 */
    @Excel(name = "邮箱")
    private String email;

    /** 消息内容 */
    @Excel(name = "消息内容")
    private String content;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;
}
