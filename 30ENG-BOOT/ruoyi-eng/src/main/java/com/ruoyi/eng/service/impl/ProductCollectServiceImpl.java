package com.ruoyi.eng.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.eng.mapper.ProductCollectMapper;
import com.ruoyi.eng.domain.ProductCollect;
import com.ruoyi.eng.service.IProductCollectService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;

/**
 * 收藏Service业务层处理
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
@Service
public class ProductCollectServiceImpl extends ServiceImpl<ProductCollectMapper, ProductCollect> implements IProductCollectService
{
    @Autowired
    private ProductCollectMapper productCollectMapper;

    /**
     * 查询收藏
     * 
     * @param id 收藏主键
     * @return 收藏
     */
    @Override
    public ProductCollect selectProductCollectById(Long id)
    {
        return productCollectMapper.selectProductCollectById(id);
    }

    /**
     * 查询收藏列表
     * 
     * @param productCollect 收藏
     * @return 收藏
     */
    @Override
    public List<ProductCollect> selectProductCollectList(ProductCollect productCollect)
    {
        return productCollectMapper.selectProductCollectList(productCollect);
    }

    /**
     * 新增收藏
     * 
     * @param productCollect 收藏
     * @return 结果
     */
    @Override
    public int insertProductCollect(ProductCollect productCollect)
    {
        productCollect.setCreateTime(DateUtils.getNowDate());
        return productCollectMapper.insertProductCollect(productCollect);
    }

    /**
     * 修改收藏
     * 
     * @param productCollect 收藏
     * @return 结果
     */
    @Override
    public int updateProductCollect(ProductCollect productCollect)
    {
        productCollect.setUpdateTime(DateUtils.getNowDate());
        return productCollectMapper.updateProductCollect(productCollect);
    }

    /**
     * 批量删除收藏
     * 
     * @param ids 需要删除的收藏主键
     * @return 结果
     */
    @Override
    public int deleteProductCollectByIds(Long[] ids)
    {
        return productCollectMapper.deleteProductCollectByIds(ids);
    }

    /**
     * 删除收藏信息
     * 
     * @param id 收藏主键
     * @return 结果
     */
    @Override
    public int deleteProductCollectById(Long id)
    {
        return productCollectMapper.deleteProductCollectById(id);
    }
}
