package com.ruoyi.eng.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.ruoyi.eng.domain.QuoteOrder;

import java.util.List;

/**
 * 报价Service接口
 *
 * @author 30ENG
 * @date 2024-01-10
 */
public interface IQuoteOrderService extends IService<QuoteOrder> {
    /**
     * 查询报价
     *
     * @param id 报价主键
     * @return 报价
     */
    public QuoteOrder selectQuoteOrderById(Long id);

    /**
     * 查询报价列表
     *
     * @param quoteOrder 报价
     * @return 报价集合
     */
    public List<QuoteOrder> selectQuoteOrderList(QuoteOrder quoteOrder);

    /**
     * 新增报价
     *
     * @param quoteOrder 报价
     * @return 结果
     */
    public int insertQuoteOrder(QuoteOrder quoteOrder);

    /**
     * 修改报价
     *
     * @param quoteOrder 报价
     * @return 结果
     */
    public int updateQuoteOrder(QuoteOrder quoteOrder);

    /**
     * 批量删除报价
     *
     * @param ids 需要删除的报价主键集合
     * @return 结果
     */
    public int deleteQuoteOrderByIds(Long[] ids);

    /**
     * 删除报价信息
     *
     * @param id 报价主键
     * @return 结果
     */
    public int deleteQuoteOrderById(Long id);

    /**
     * 创建报价
     *
     * @param quoteOrder
     */
    void createQuote(QuoteOrder quoteOrder);
}
