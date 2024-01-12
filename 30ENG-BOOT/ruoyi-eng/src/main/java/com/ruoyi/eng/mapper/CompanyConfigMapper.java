package com.ruoyi.eng.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.eng.domain.CompanyConfig;

import java.util.List;

/**
 * 公司配置Mapper接口
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
public interface CompanyConfigMapper extends BaseMapper<CompanyConfig>
{
    /**
     * 查询公司配置
     * 
     * @param id 公司配置主键
     * @return 公司配置
     */
    public CompanyConfig selectCompanyConfigById(Long id);

    /**
     * 查询公司配置列表
     * 
     * @param companyConfig 公司配置
     * @return 公司配置集合
     */
    public List<CompanyConfig> selectCompanyConfigList(CompanyConfig companyConfig);

    /**
     * 新增公司配置
     * 
     * @param companyConfig 公司配置
     * @return 结果
     */
    public int insertCompanyConfig(CompanyConfig companyConfig);

    /**
     * 修改公司配置
     * 
     * @param companyConfig 公司配置
     * @return 结果
     */
    public int updateCompanyConfig(CompanyConfig companyConfig);

    /**
     * 删除公司配置
     * 
     * @param id 公司配置主键
     * @return 结果
     */
    public int deleteCompanyConfigById(Long id);

    /**
     * 批量删除公司配置
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteCompanyConfigByIds(Long[] ids);
}
