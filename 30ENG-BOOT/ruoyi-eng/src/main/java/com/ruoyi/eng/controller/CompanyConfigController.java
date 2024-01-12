package com.ruoyi.eng.controller;

import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.eng.domain.CompanyConfig;
import com.ruoyi.eng.service.ICompanyConfigService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 公司配置Controller
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@RestController
@RequestMapping("/eng/companyConfig")
public class CompanyConfigController extends BaseController
{
    @Autowired
    private ICompanyConfigService companyConfigService;

    /**
     * 查询公司配置列表
     */
    @PreAuthorize("@ss.hasPermi('eng:companyConfig:list')")
    @GetMapping("/list")
    public TableDataInfo list(CompanyConfig companyConfig)
    {
        startPage();
        List<CompanyConfig> list = companyConfigService.selectCompanyConfigList(companyConfig);
        return getDataTable(list);
    }

    /**
     * 导出公司配置列表
     */
    @PreAuthorize("@ss.hasPermi('eng:companyConfig:export')")
    @Log(title = "公司配置", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, CompanyConfig companyConfig)
    {
        List<CompanyConfig> list = companyConfigService.selectCompanyConfigList(companyConfig);
        ExcelUtil<CompanyConfig> util = new ExcelUtil<CompanyConfig>(CompanyConfig.class);
        util.exportExcel(response, list, "公司配置数据");
    }

    /**
     * 获取公司配置详细信息
     */
    @PreAuthorize("@ss.hasPermi('eng:companyConfig:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(companyConfigService.selectCompanyConfigById(id));
    }

    /**
     * 新增公司配置
     */
    @PreAuthorize("@ss.hasPermi('eng:companyConfig:add')")
    @Log(title = "公司配置", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody CompanyConfig companyConfig)
    {
        return toAjax(companyConfigService.insertCompanyConfig(companyConfig));
    }

    /**
     * 修改公司配置
     */
    @PreAuthorize("@ss.hasPermi('eng:companyConfig:edit')")
    @Log(title = "公司配置", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody CompanyConfig companyConfig)
    {
        return toAjax(companyConfigService.updateCompanyConfig(companyConfig));
    }

    /**
     * 删除公司配置
     */
    @PreAuthorize("@ss.hasPermi('eng:companyConfig:remove')")
    @Log(title = "公司配置", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(companyConfigService.deleteCompanyConfigByIds(ids));
    }
}
