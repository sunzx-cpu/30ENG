package com.ruoyi.eng.domain;

import com.baomidou.mybatisplus.annotation.TableName;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 收藏对象 en_product_collect
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@EqualsAndHashCode(callSuper = true)
@Data
@TableName("en_product_collect")
public class ProductCollect extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键id */
    private Long id;

    /** 用户id */
    @Excel(name = "用户id")
    private Long userId;

    /** 产品id */
    @Excel(name = "产品id")
    private Long productId;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;
}
