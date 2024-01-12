package com.ruoyi.eng.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 报价对象 en_quote_order
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
public class QuoteOrder extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键id */
    private Long id;

    /** 用户id */
    @Excel(name = "用户id")
    private Long userId;

    /** 分类id */
    @Excel(name = "分类id")
    private Long categoryId;

    /** 产品id(多个逗号分隔) */
    @Excel(name = "产品id(多个逗号分隔)")
    private String productId;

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

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }
    public void setUserId(Long userId) 
    {
        this.userId = userId;
    }

    public Long getUserId() 
    {
        return userId;
    }
    public void setCategoryId(Long categoryId) 
    {
        this.categoryId = categoryId;
    }

    public Long getCategoryId() 
    {
        return categoryId;
    }
    public void setProductId(String productId) 
    {
        this.productId = productId;
    }

    public String getProductId() 
    {
        return productId;
    }
    public void setDecorationDate(Date decorationDate) 
    {
        this.decorationDate = decorationDate;
    }

    public Date getDecorationDate() 
    {
        return decorationDate;
    }
    public void setDecorationPrice(String decorationPrice) 
    {
        this.decorationPrice = decorationPrice;
    }

    public String getDecorationPrice() 
    {
        return decorationPrice;
    }
    public void setUnitSize(Long unitSize) 
    {
        this.unitSize = unitSize;
    }

    public Long getUnitSize() 
    {
        return unitSize;
    }
    public void setHomeName(String homeName) 
    {
        this.homeName = homeName;
    }

    public String getHomeName() 
    {
        return homeName;
    }
    public void setSpecialRequirements(String specialRequirements) 
    {
        this.specialRequirements = specialRequirements;
    }

    public String getSpecialRequirements() 
    {
        return specialRequirements;
    }
    public void setDelFlag(String delFlag) 
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag() 
    {
        return delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("userId", getUserId())
            .append("categoryId", getCategoryId())
            .append("productId", getProductId())
            .append("decorationDate", getDecorationDate())
            .append("decorationPrice", getDecorationPrice())
            .append("unitSize", getUnitSize())
            .append("homeName", getHomeName())
            .append("specialRequirements", getSpecialRequirements())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("delFlag", getDelFlag())
            .toString();
    }
}
