package com.ruoyi.eng.mapper;

import java.util.List;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.eng.domain.QuoteOrder;

/**
 * 报价Mapper接口
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
public interface QuoteOrderMapper extends BaseMapper<QuoteOrder>
{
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
     * 删除报价
     * 
     * @param id 报价主键
     * @return 结果
     */
    public int deleteQuoteOrderById(Long id);

    /**
     * 批量删除报价
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteQuoteOrderByIds(Long[] ids);
}
