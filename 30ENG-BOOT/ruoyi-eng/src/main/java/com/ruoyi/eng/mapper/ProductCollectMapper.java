package com.ruoyi.eng.mapper;

import java.util.List;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.eng.domain.ProductCollect;

/**
 * 收藏Mapper接口
 * 
 * @author 30ENG
 * @date 2024-01-10
 */
public interface ProductCollectMapper extends BaseMapper<ProductCollect>
{
    /**
     * 查询收藏
     * 
     * @param id 收藏主键
     * @return 收藏
     */
    public ProductCollect selectProductCollectById(Long id);

    /**
     * 查询收藏列表
     * 
     * @param productCollect 收藏
     * @return 收藏集合
     */
    public List<ProductCollect> selectProductCollectList(ProductCollect productCollect);

    /**
     * 新增收藏
     * 
     * @param productCollect 收藏
     * @return 结果
     */
    public int insertProductCollect(ProductCollect productCollect);

    /**
     * 修改收藏
     * 
     * @param productCollect 收藏
     * @return 结果
     */
    public int updateProductCollect(ProductCollect productCollect);

    /**
     * 删除收藏
     * 
     * @param id 收藏主键
     * @return 结果
     */
    public int deleteProductCollectById(Long id);

    /**
     * 批量删除收藏
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteProductCollectByIds(Long[] ids);
}
