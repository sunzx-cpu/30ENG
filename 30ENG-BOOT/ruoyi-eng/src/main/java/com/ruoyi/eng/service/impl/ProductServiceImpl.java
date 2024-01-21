package com.ruoyi.eng.service.impl;

import cn.hutool.core.collection.CollectionUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.eng.domain.Product;
import com.ruoyi.eng.domain.ProductCategory;
import com.ruoyi.eng.domain.ProductCollect;
import com.ruoyi.eng.mapper.ProductCollectMapper;
import com.ruoyi.eng.mapper.ProductMapper;
import com.ruoyi.eng.service.IProductCategoryService;
import com.ruoyi.eng.service.IProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 产品Service业务层处理
 *
 * @author 30ENG
 * @date 2024-01-10
 */
@Service
public class ProductServiceImpl extends ServiceImpl<ProductMapper, Product> implements IProductService {
    @Autowired
    private ProductMapper productMapper;
    @Autowired
    private IProductCategoryService productCategoryService;
    @Autowired
    private ProductCollectMapper productCollectMapper;

    /**
     * 查询产品
     *
     * @param id 产品主键
     * @return 产品
     */
    @Override
    public Product selectProductById(Long id) {
        return productMapper.selectProductById(id);
    }

    /**
     * 查询产品列表
     *
     * @param product 产品
     * @return 产品
     */
    @Override
    public List<Product> selectProductList(Product product) {
        List<Product> productList = productMapper.selectProductList(product);
        if (CollectionUtil.isNotEmpty(productList)) {
            productList.forEach(item -> {
                ProductCategory productCategory = productCategoryService.selectProductCategoryById(item.getCategoryId());
                if (productCategory != null) {
                    item.setCategoryName(productCategory.getName());
                }
                // 查询是否收藏
                ProductCollect productCollect = productCollectMapper.selectOne(new QueryWrapper<ProductCollect>()
                        .eq("user_id", product.getUserId())
                        .eq("product_id", item.getId())
                        .eq("del_flag", "0")
                        .last("limit 1"));
                item.setCollect(productCollect != null);
            });
        }
        return productList;
    }

    /**
     * 新增产品
     *
     * @param product 产品
     * @return 结果
     */
    @Override
    public int insertProduct(Product product) {
        product.setCreateTime(DateUtils.getNowDate());
        return productMapper.insertProduct(product);
    }

    /**
     * 修改产品
     *
     * @param product 产品
     * @return 结果
     */
    @Override
    public int updateProduct(Product product) {
        product.setUpdateTime(DateUtils.getNowDate());
        return productMapper.updateProduct(product);
    }

    /**
     * 批量删除产品
     *
     * @param ids 需要删除的产品主键
     * @return 结果
     */
    @Override
    public int deleteProductByIds(Long[] ids) {
        return productMapper.deleteProductByIds(ids);
    }

    /**
     * 删除产品信息
     *
     * @param id 产品主键
     * @return 结果
     */
    @Override
    public int deleteProductById(Long id) {
        return productMapper.deleteProductById(id);
    }
}
