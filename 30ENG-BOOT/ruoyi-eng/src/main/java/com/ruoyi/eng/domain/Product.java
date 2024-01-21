package com.ruoyi.eng.domain;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 产品对象 en_product
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@EqualsAndHashCode(callSuper = true)
@Data
@TableName("en_product")
public class Product extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键id */
    private Long id;

    /** 分类id */
    @Excel(name = "分类id")
    private Long categoryId;
    @TableField(exist = false)
    private String categoryName;

    /** 标题 */
    @Excel(name = "标题")
    private String title;

    /** 副标题 */
    @Excel(name = "副标题")
    private String subtitle;

    /** 简介 */
    @Excel(name = "简介")
    private String intro;

    /** 详情 */
    @Excel(name = "详情")
    private String detail;

    /** 封面 */
    @Excel(name = "封面")
    private String cover;

    /** 尺寸 */
    @Excel(name = "尺寸")
    private String size;

    /** 是否首页展示（0否 1是） */
    @Excel(name = "是否首页展示", readConverterExp = "0=否,1=是")
    private String showIndex;

    /** 是否推荐（0否 1是） */
    @Excel(name = "是否推荐", readConverterExp = "0=否,1=是")
    private String showRecommend;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    @TableField(exist = false)
    private Long userId;

    @TableField(exist = false)
    private Boolean collect;

}
