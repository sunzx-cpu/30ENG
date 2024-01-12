package com.ruoyi.eng.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.eng.domain.QuoteOrder;
import com.ruoyi.eng.service.IQuoteOrderService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 报价Controller
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@RestController
@RequestMapping("/eng/quoteOrder")
public class QuoteOrderController extends BaseController
{
    @Autowired
    private IQuoteOrderService quoteOrderService;

    /**
     * 查询报价列表
     */
    @PreAuthorize("@ss.hasPermi('eng:quoteOrder:list')")
    @GetMapping("/list")
    public TableDataInfo list(QuoteOrder quoteOrder)
    {
        startPage();
        List<QuoteOrder> list = quoteOrderService.selectQuoteOrderList(quoteOrder);
        return getDataTable(list);
    }

    /**
     * 导出报价列表
     */
    @PreAuthorize("@ss.hasPermi('eng:quoteOrder:export')")
    @Log(title = "报价", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, QuoteOrder quoteOrder)
    {
        List<QuoteOrder> list = quoteOrderService.selectQuoteOrderList(quoteOrder);
        ExcelUtil<QuoteOrder> util = new ExcelUtil<QuoteOrder>(QuoteOrder.class);
        util.exportExcel(response, list, "报价数据");
    }

    /**
     * 获取报价详细信息
     */
    @PreAuthorize("@ss.hasPermi('eng:quoteOrder:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(quoteOrderService.selectQuoteOrderById(id));
    }

    /**
     * 新增报价
     */
    @PreAuthorize("@ss.hasPermi('eng:quoteOrder:add')")
    @Log(title = "报价", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody QuoteOrder quoteOrder)
    {
        return toAjax(quoteOrderService.insertQuoteOrder(quoteOrder));
    }

    /**
     * 修改报价
     */
    @PreAuthorize("@ss.hasPermi('eng:quoteOrder:edit')")
    @Log(title = "报价", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody QuoteOrder quoteOrder)
    {
        return toAjax(quoteOrderService.updateQuoteOrder(quoteOrder));
    }

    /**
     * 删除报价
     */
    @PreAuthorize("@ss.hasPermi('eng:quoteOrder:remove')")
    @Log(title = "报价", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(quoteOrderService.deleteQuoteOrderByIds(ids));
    }
}
