package com.ruoyi.eng.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.ruoyi.eng.domain.ProductCollect;

import java.util.List;

/**
 * 收藏Service接口
 *
 * @author 30ENG
 * @date 2024-01-10
 */
public interface IProductCollectService extends IService<ProductCollect> {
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
     * 新增收藏
     *
     * @param productCollect 收藏
     */
    public void addCollect(ProductCollect productCollect);

    /**
     * 修改收藏
     *
     * @param productCollect 收藏
     */
    public void cancelCollect(ProductCollect productCollect);

    /**
     * 批量删除收藏
     *
     * @param ids 需要删除的收藏主键集合
     * @return 结果
     */
    public int deleteProductCollectByIds(Long[] ids);

    /**
     * 删除收藏信息
     *
     * @param id 收藏主键
     * @return 结果
     */
    public int deleteProductCollectById(Long id);
}
