package com.ruoyi.eng.domain;

import com.baomidou.mybatisplus.annotation.TableName;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 产品分类对象 en_product_category
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@EqualsAndHashCode(callSuper = true)
@Data
@TableName("en_product_category")
public class ProductCategory extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键id */
    private Long id;

    /** 名称 */
    @Excel(name = "名称")
    private String name;

    /** 封面 */
    @Excel(name = "封面")
    private String cover;

    /** 是否首页展示（0否 1是） */
    @Excel(name = "是否首页展示", readConverterExp = "0=否,1=是")
    private String showIndex;

    /**
     * 图标
     */
    private String icon;
}
