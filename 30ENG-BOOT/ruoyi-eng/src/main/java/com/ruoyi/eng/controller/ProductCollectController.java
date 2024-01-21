package com.ruoyi.eng.controller;

import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.eng.domain.ProductCollect;
import com.ruoyi.eng.service.IProductCollectService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 收藏Controller
 *
 * @author 30ENG
 * @date 2024-01-10
 */
@RestController
@RequestMapping("/eng/productCollect")
public class ProductCollectController extends BaseController {
    @Autowired
    private IProductCollectService productCollectService;

    /**
     * 查询收藏列表
     */
    @PreAuthorize("@ss.hasPermi('eng:productCollect:list')")
    @GetMapping("/list")
    public TableDataInfo list(ProductCollect productCollect) {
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
    public void export(HttpServletResponse response, ProductCollect productCollect) {
        List<ProductCollect> list = productCollectService.selectProductCollectList(productCollect);
        ExcelUtil<ProductCollect> util = new ExcelUtil<ProductCollect>(ProductCollect.class);
        util.exportExcel(response, list, "收藏数据");
    }

    /**
     * 获取收藏详细信息
     */
    @PreAuthorize("@ss.hasPermi('eng:productCollect:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(productCollectService.selectProductCollectById(id));
    }

    /**
     * 加入收藏
     */
    @PreAuthorize("@ss.hasPermi('eng:productCollect:add')")
    @Log(title = "收藏", businessType = BusinessType.INSERT)
    @PostMapping("addCollect")
    public AjaxResult add(@RequestBody ProductCollect productCollect) {
        productCollect.setUserId(getUserId());
        productCollectService.addCollect(productCollect);
        return success();
    }

    /**
     * 取消收藏
     */
    @PreAuthorize("@ss.hasPermi('eng:productCollect:edit')")
    @Log(title = "收藏", businessType = BusinessType.UPDATE)
    @PostMapping("cancelCollect")
    public AjaxResult edit(@RequestBody ProductCollect productCollect) {
        productCollect.setUserId(getUserId());
        productCollectService.cancelCollect(productCollect);
        return success();
    }

    /**
     * 删除收藏
     */
    @PreAuthorize("@ss.hasPermi('eng:productCollect:remove')")
    @Log(title = "收藏", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(productCollectService.deleteProductCollectByIds(ids));
    }
}
