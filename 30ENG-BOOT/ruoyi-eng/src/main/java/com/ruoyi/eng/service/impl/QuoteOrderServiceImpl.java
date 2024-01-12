package com.ruoyi.eng.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.eng.mapper.QuoteOrderMapper;
import com.ruoyi.eng.domain.QuoteOrder;
import com.ruoyi.eng.service.IQuoteOrderService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;

/**
 * 报价Service业务层处理
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@Service
public class QuoteOrderServiceImpl extends ServiceImpl<QuoteOrderMapper, QuoteOrder> implements IQuoteOrderService
{
    @Autowired
    private QuoteOrderMapper quoteOrderMapper;

    /**
     * 查询报价
     * 
     * @param id 报价主键
     * @return 报价
     */
    @Override
    public QuoteOrder selectQuoteOrderById(Long id)
    {
        return quoteOrderMapper.selectQuoteOrderById(id);
    }

    /**
     * 查询报价列表
     * 
     * @param quoteOrder 报价
     * @return 报价
     */
    @Override
    public List<QuoteOrder> selectQuoteOrderList(QuoteOrder quoteOrder)
    {
        return quoteOrderMapper.selectQuoteOrderList(quoteOrder);
    }

    /**
     * 新增报价
     * 
     * @param quoteOrder 报价
     * @return 结果
     */
    @Override
    public int insertQuoteOrder(QuoteOrder quoteOrder)
    {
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
    public int updateQuoteOrder(QuoteOrder quoteOrder)
    {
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
    public int deleteQuoteOrderByIds(Long[] ids)
    {
        return quoteOrderMapper.deleteQuoteOrderByIds(ids);
    }

    /**
     * 删除报价信息
     * 
     * @param id 报价主键
     * @return 结果
     */
    @Override
    public int deleteQuoteOrderById(Long id)
    {
        return quoteOrderMapper.deleteQuoteOrderById(id);
    }
}
