package com.ruoyi.common.core.domain.model;

import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 用户注册对象
 *
 * @author ruoyi
 */
@EqualsAndHashCode(callSuper = true)
@Data
public class RegisterBody extends LoginBody {
    /**
     * 姓名
     */
    private String nickName;
    /**
     * 電話
     */
    private String phonenumber;
}
