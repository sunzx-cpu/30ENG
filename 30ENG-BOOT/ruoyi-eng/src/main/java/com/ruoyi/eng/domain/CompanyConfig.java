package com.ruoyi.eng.domain;

import com.baomidou.mybatisplus.annotation.TableName;
import com.ruoyi.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.math.BigDecimal;

/**
 * 公司配置对象 en_company_config
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@EqualsAndHashCode(callSuper = true)
@Data
@TableName("en_company_config")
public class CompanyConfig extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键id */
    private Long id;

    /** 名称 */
    private String name;

    /** logo */
    private String logo;

    /** 封面 */
    private String cover;

    /** 轮播图 */
    private String carousel;

    /** 介绍 */
    private String intro;

    /** 电话 */
    private String phone;

    /** 电邮 */
    private String email;

    /** 营业时间 */
    private String businessHours;

    /** 地址 */
    private String address;

    /** 经度 */
    private BigDecimal lng;

    /** 纬度 */
    private BigDecimal lat;
}
