package com.ruoyi.eng.domain;

import com.baomidou.mybatisplus.annotation.TableName;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 评分对象 en_score
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@EqualsAndHashCode(callSuper = true)
@Data
@TableName("en_score")
public class Score extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键id */
    private Long id;

    /** 用户id */
    @Excel(name = "用户id")
    private Long userId;

    /** 名字 */
    @Excel(name = "名字")
    private String name;

    /** 头像地址 */
    @Excel(name = "头像地址")
    private String avatar;

    /** 评分内容 */
    @Excel(name = "评分内容")
    private String content;

    /** 评分 */
    @Excel(name = "评分")
    private Long score;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;
}
