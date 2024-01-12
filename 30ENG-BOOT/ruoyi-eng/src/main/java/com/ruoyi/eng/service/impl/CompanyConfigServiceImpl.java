package com.ruoyi.eng.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.eng.domain.CompanyConfig;
import com.ruoyi.eng.mapper.CompanyConfigMapper;
import com.ruoyi.eng.service.ICompanyConfigService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 公司配置Service业务层处理
 *
 * @author 30ENG
 * @date 2024-01-10
 */
@Service
public class CompanyConfigServiceImpl extends ServiceImpl<CompanyConfigMapper, CompanyConfig> implements ICompanyConfigService {
    @Autowired
    private CompanyConfigMapper companyConfigMapper;

    /**
     * 查询公司配置
     *
     * @param id 公司配置主键
     * @return 公司配置
     */
    @Override
    public CompanyConfig selectCompanyConfigById(Long id) {
        return companyConfigMapper.selectCompanyConfigById(id);
    }

    /**
     * 查询公司配置列表
     *
     * @param companyConfig 公司配置
     * @return 公司配置
     */
    @Override
    public List<CompanyConfig> selectCompanyConfigList(CompanyConfig companyConfig) {
        return companyConfigMapper.selectCompanyConfigList(companyConfig);
    }

    /**
     * 新增公司配置
     *
     * @param companyConfig 公司配置
     * @return 结果
     */
    @Override
    public int insertCompanyConfig(CompanyConfig companyConfig) {
        companyConfig.setCreateTime(DateUtils.getNowDate());
        return companyConfigMapper.insertCompanyConfig(companyConfig);
    }

    /**
     * 修改公司配置
     *
     * @param companyConfig 公司配置
     * @return 结果
     */
    @Override
    public int updateCompanyConfig(CompanyConfig companyConfig) {
        companyConfig.setUpdateTime(DateUtils.getNowDate());
        return companyConfigMapper.updateCompanyConfig(companyConfig);
    }

    /**
     * 批量删除公司配置
     *
     * @param ids 需要删除的公司配置主键
     * @return 结果
     */
    @Override
    public int deleteCompanyConfigByIds(Long[] ids) {
        return companyConfigMapper.deleteCompanyConfigByIds(ids);
    }

    /**
     * 删除公司配置信息
     *
     * @param id 公司配置主键
     * @return 结果
     */
    @Override
    public int deleteCompanyConfigById(Long id) {
        return companyConfigMapper.deleteCompanyConfigById(id);
    }
}
