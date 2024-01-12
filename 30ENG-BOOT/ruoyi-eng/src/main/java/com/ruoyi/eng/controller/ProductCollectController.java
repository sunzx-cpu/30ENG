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
import com.ruoyi.eng.domain.ProductCollect;
import com.ruoyi.eng.service.IProductCollectService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 收藏Controller
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@RestController
@RequestMapping("/eng/productCollect")
public class ProductCollectController extends BaseController
{
    @Autowired
    private IProductCollectService productCollectService;

    /**
     * 查询收藏列表
     */
    @PreAuthorize("@ss.hasPermi('eng:productCollect:list')")
    @GetMapping("/list")
    public TableDataInfo list(ProductCollect productCollect)
    {
        startPage();
        List<ProductCollect> list = productCollectService.selectProductCollectList(productCollect);
        return getDataTable(list);
    }

    /**
     * 导出收藏列表
     */
    @PreAuthorize("@ss.hasPermi('eng:productCollect:export')")
    @Log(title = "收藏", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ProductCollect productCollect)
    {
        List<ProductCollect> list = productCollectService.selectProductCollectList(productCollect);
        ExcelUtil<ProductCollect> util = new ExcelUtil<ProductCollect>(ProductCollect.class);
        util.exportExcel(response, list, "收藏数据");
    }

    /**
     * 获取收藏详细信息
     */
    @PreAuthorize("@ss.hasPermi('eng:productCollect:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(productCollectService.selectProductCollectById(id));
    }

    /**
     * 新增收藏
     */
    @PreAuthorize("@ss.hasPermi('eng:productCollect:add')")
    @Log(title = "收藏", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ProductCollect productCollect)
    {
        return toAjax(productCollectService.insertProductCollect(productCollect));
    }

    /**
     * 修改收藏
     */
    @PreAuthorize("@ss.hasPermi('eng:productCollect:edit')")
    @Log(title = "收藏", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ProductCollect productCollect)
    {
        return toAjax(productCollectService.updateProductCollect(productCollect));
    }

    /**
     * 删除收藏
     */
    @PreAuthorize("@ss.hasPermi('eng:productCollect:remove')")
    @Log(title = "收藏", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(productCollectService.deleteProductCollectByIds(ids));
    }
}
