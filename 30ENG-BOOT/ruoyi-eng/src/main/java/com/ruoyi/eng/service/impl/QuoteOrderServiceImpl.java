package com.ruoyi.eng.service.impl;

import cn.hutool.core.text.StrBuilder;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.eng.domain.Product;
import com.ruoyi.eng.domain.QuoteOrder;
import com.ruoyi.eng.mapper.ProductCategoryMapper;
import com.ruoyi.eng.mapper.ProductMapper;
import com.ruoyi.eng.mapper.QuoteOrderMapper;
import com.ruoyi.eng.service.IQuoteOrderService;
import com.ruoyi.eng.threeServer.EmailService;
import com.ruoyi.system.service.ISysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 报价Service业务层处理
 *
 * @author 30ENG
 * @date 2024-01-10
 */
@Service
public class QuoteOrderServiceImpl extends ServiceImpl<QuoteOrderMapper, QuoteOrder> implements IQuoteOrderService {
    @Resource
    private QuoteOrderMapper quoteOrderMapper;
    @Autowired
    private EmailService emailService;
    @Autowired
    private ISysUserService sysUserService;
    @Resource
    private ProductMapper productMapper;
    @Resource
    private ProductCategoryMapper productCategoryMapper;

    /**
     * 查询报价
     *
     * @param id 报价主键
     * @return 报价
     */
    @Override
    public QuoteOrder selectQuoteOrderById(Long id) {
        return quoteOrderMapper.selectQuoteOrderById(id);
    }

    /**
     * 查询报价列表
     *
     * @param quoteOrder 报价
     * @return 报价
     */
    @Override
    public List<QuoteOrder> selectQuoteOrderList(QuoteOrder quoteOrder) {
        List<QuoteOrder> quoteOrders = quoteOrderMapper.selectQuoteOrderList(quoteOrder);
        quoteOrders.forEach(item -> {
            item.setNickName(sysUserService.selectUserById(item.getUserId()).getNickName());
            item.setCategoryName(productCategoryMapper.selectProductCategoryById(item.getCategoryId()).getName());
            item.setProductName(productMapper.selectBatchIds(Arrays.asList(item.getProductId().split(","))).stream().map(Product::getTitle).collect(Collectors.joining(",")));
        });
        return quoteOrders;
    }

    /**
     * 新增报价
     *
     * @param quoteOrder 报价
     * @return 结果
     */
    @Override
    public int insertQuoteOrder(QuoteOrder quoteOrder) {
        quoteOrder.setCreateTime(DateUtils.getNowDate());
        return quoteOrderMapper.insertQuoteOrder(quoteOrder);
    }

    /**
     * 修改报价
     *
     * @param quoteOrder 报价
     * @return 结果
     */
    @Override
    public int updateQuoteOrder(QuoteOrder quoteOrder) {
        quoteOrder.setUpdateTime(DateUtils.getNowDate());
        return quoteOrderMapper.updateQuoteOrder(quoteOrder);
    }

    /**
     * 批量删除报价
     *
     * @param ids 需要删除的报价主键
     * @return 结果
     */
    @Override
    public int deleteQuoteOrderByIds(Long[] ids) {
        return quoteOrderMapper.deleteQuoteOrderByIds(ids);
    }

    /**
     * 删除报价信息
     *
     * @param id 报价主键
     * @return 结果
     */
    @Override
    public int deleteQuoteOrderById(Long id) {
        return quoteOrderMapper.deleteQuoteOrderById(id);
    }

    @Override
    @Transactional
    public void createQuote(QuoteOrder quoteOrder) {
        SysUser user = sysUserService.selectUserById(quoteOrder.getUserId());
        // 创建报价
        quoteOrderMapper.insert(quoteOrder);
        // 查询分类
//        ProductCategory productCategory = productCategoryMapper.selectById(quoteOrder.getCategoryId());
        // 查询产品
        List<Product> productList = productMapper.selectBatchIds(Arrays.asList(quoteOrder.getProductId().split(",")));
        String productNames = productList.stream().map(Product::getTitle).collect(Collectors.joining(","));
        // 发送邮件
        String fromAddress = user.getNickName() + "<" + user.getEmail() + ">";
        String subject = quoteOrder.getHomeName() + "屋苑装修报价单";
        StrBuilder text = new StrBuilder();
        text.append("聯系電話：").append(user.getPhonenumber());
        text.append(System.lineSeparator());
        text.append("1、服務分類：").append(productNames);
        text.append(System.lineSeparator());
        text.append("2、裝修日期：").append(quoteOrder.getDecorationDate());
        text.append(System.lineSeparator());
        text.append("3、裝修預算：").append(quoteOrder.getDecorationPrice());
        text.append(System.lineSeparator());
        text.append("4、單位呎數：").append(quoteOrder.getUnitSize()).append("呎");
        text.append(System.lineSeparator());
        text.append("4、特別要求：").append(quoteOrder.getSpecialRequirements());
        emailService.sendEmail(fromAddress, subject, text.toString());
    }
}
