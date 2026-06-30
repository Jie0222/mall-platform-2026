package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.cart.StoreCart;
import com.example.crmeb.common.model.product.StoreProduct;
import com.example.crmeb.service.mapper.StoreCartMapper;
import com.example.crmeb.service.service.StoreCartService;
import com.example.crmeb.service.service.StoreProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class StoreCartServiceImpl extends ServiceImpl<StoreCartMapper, StoreCart> implements StoreCartService {

    @Autowired
    private StoreProductService storeProductService;

    @Override
    public boolean saveCart(StoreCart cart) {
        // 检查购物车中是否已有相同 uid + productId 的商品
        StoreCart exist = lambdaQuery()
                .eq(StoreCart::getUid, cart.getUid())
                .eq(StoreCart::getProductId, cart.getProductId())
                .eq(StoreCart::getIsDel, false)
                .one();
        if (exist != null) {
            // 已存在：合并数量
            exist.setCartNum(exist.getCartNum() + cart.getCartNum());
            return updateById(exist);
        }
        // 不存在：新增
        return save(cart);
    }

    @Override
    public List<Map<String, Object>> getUserCart(Integer uid) {
        List<StoreCart> cartItems = lambdaQuery()
                .eq(StoreCart::getUid, uid)
                .eq(StoreCart::getIsDel, false)
                .list();

        List<Map<String, Object>> result = new ArrayList<>();
        for (StoreCart cart : cartItems) {
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("id", cart.getId());
            item.put("uid", cart.getUid());
            item.put("type", cart.getType());
            item.put("productId", cart.getProductId());
            item.put("cartNum", cart.getCartNum());
            item.put("cartPrice", cart.getCartPrice());
            item.put("combinationId", cart.getCombinationId());
            item.put("seckillId", cart.getSeckillId());
            item.put("bargainId", cart.getBargainId());
            item.put("isPay", cart.getIsPay());
            item.put("isNew", cart.getIsNew());
            item.put("createTime", cart.getCreateTime());

            // 关联商品信息
            if (cart.getProductId() != null) {
                StoreProduct product = storeProductService.getById(cart.getProductId());
                if (product != null) {
                    Map<String, Object> productInfo = new LinkedHashMap<>();
                    productInfo.put("image", product.getImage());
                    productInfo.put("storeName", product.getStoreName());
                    productInfo.put("price", product.getPrice());
                    productInfo.put("otPrice", product.getOtPrice());
                    productInfo.put("unitName", product.getUnitName());
                    item.put("productInfo", productInfo);
                }
            }
            result.add(item);
        }
        return result;
    }
}
