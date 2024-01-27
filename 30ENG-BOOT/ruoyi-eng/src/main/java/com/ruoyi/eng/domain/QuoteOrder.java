package com.ruoyi.eng.domain;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.Date;

/**
 * 报价对象 en_quote_order
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@EqualsAndHashCode(callSuper = true)
@Data
@TableName("en_quote_order")
public class QuoteOrder extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键id */
    private Long id;

    /** 用户id */
    @Excel(name = "用户id")
    private Long userId;
    @TableField(exist = false)
    private String nickName;

    /** 分类id */
    @Excel(name = "分类id")
    private Long categoryId;
    @TableField(exist = false)
    private String categoryName;

    /** 产品id(多个逗号分隔) */
    @Excel(name = "产品id(多个逗号分隔)")
    private String productId;
    @TableField(exist = false)
    private String productName;

    /** 装修日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "装修日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date decorationDate;

    /** 装修预算 */
    @Excel(name = "装修预算")
    private String decorationPrice;

    /** 单位尺数 */
    @Excel(name = "单位尺数")
    private Long unitSize;

    /** 屋苑名称 */
    @Excel(name = "屋苑名称")
    private String homeName;

    /** 特别要求 */
    @Excel(name = "特别要求")
    private String specialRequirements;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

}
