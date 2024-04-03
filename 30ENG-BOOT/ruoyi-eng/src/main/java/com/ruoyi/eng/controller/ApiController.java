package com.ruoyi.eng.controller;

import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.eng.domain.*;
import com.ruoyi.eng.service.*;
import com.ruoyi.system.service.ISysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * App接口
 *
 * @author sunzx
 */
@RestController
@RequestMapping("/app/api")
public class ApiController extends BaseController {
    @Autowired
    private ICompanyConfigService companyConfigService;
    @Autowired
    private IProductCategoryService productCategoryService;
    @Autowired
    private IProductService productService;
    @Autowired
    private IProductCollectService productCollectService;
    @Autowired
    private IMessageService messageService;
    @Autowired
    private IQuoteOrderService quoteOrderService;
    @Autowired
    private IScoreService scoreService;
    @Autowired
    private ISysUserService sysUserService;

    /**
     * 获取公司配置详细信息
     */
    @GetMapping(value = "/getCompanyConfig/{id}")
    public AjaxResult getCompanyConfig(@PathVariable("id") Long id) {
        return success(companyConfigService.selectCompanyConfigById(id));
    }

    /**
     * 查询产品分类列表
     */
    @GetMapping("/getCategoryList")
    public AjaxResult getCategoryList(ProductCategory productCategory) {
        return success(productCategoryService.selectProductCategoryList(productCategory));
    }

    /**
     * 查询产品列表
     */
    @GetMapping("/getProductList")
    public TableDataInfo getProductList(Product product) {
        startPage();
//        product.setUserId(getUserId());
        List<Product> list = productService.selectProductList(product);
        return getDataTable(list);
    }

    /**
     * 获取产品详细信息
     */
    @GetMapping(value = "/getProductInfo/{id}")
    public AjaxResult getProductInfo(@PathVariable("id") Long id) {
        return success(productService.selectProductById(id));
    }

    /**
     * 加入收藏
     */
    @PostMapping("/addCollect")
    public AjaxResult addCollect(@RequestBody ProductCollect productCollect) {
        productCollect.setUserId(getUserId());
        productCollectService.addCollect(productCollect);
        return success();
    }

    /**
     * 取消收藏
     */
    @PostMapping("/cancelCollect")
    public AjaxResult cancelCollect(@RequestBody ProductCollect productCollect) {
        productCollect.setUserId(getUserId());
        productCollectService.cancelCollect(productCollect);
        return success();
    }

    /**
     * 添加留言
     */
    @PostMapping("addMessage")
    public AjaxResult addMessage(@RequestBody Message message) {
        message.setUserId(getUserId());
        return toAjax(messageService.insertMessage(message));
    }

    /**
     * 创建报价
     */
    @PostMapping("/createQuote")
    public AjaxResult createQuote(@RequestBody QuoteOrder quoteOrder) {
        quoteOrder.setUserId(getUserId());
        quoteOrderService.createQuote(quoteOrder);
        return success();
    }

    /**
     * 添加评分
     */
    @PostMapping("/addScore")
    public AjaxResult addScore(@RequestBody Score score) {
        SysUser user = getLoginUser().getUser();
        score.setUserId(getUserId());
        score.setName(user.getNickName());
        score.setAvatar(user.getAvatar());
        scoreService.save(score);
        return success();
    }

    /**
     * 查询评分列表
     */
    @GetMapping("/getScoreList")
    public TableDataInfo getScoreList() {
        startPage();
        List<Score> list = scoreService.list();
        return getDataTable(list);
    }

    /**
     * 账户注销
     */
    @GetMapping("/deleteUser")
    public AjaxResult deleteUser() {
        return AjaxResult.success(sysUserService.deleteUserById(getUserId()));
    }
}
