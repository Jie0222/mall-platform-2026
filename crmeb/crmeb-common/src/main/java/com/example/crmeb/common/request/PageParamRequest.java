package com.example.crmeb.common.request;

import lombok.Data;

import java.util.List;

@Data
public class PageParamRequest {

    private int page = 1;
    private int limit = 10;
    private String keywords;
    private Integer cid;
    private String salesOrder;
    private String priceOrder;
    /** 分类ID列表（用于一级分类查询其子分类的商品） */
    private List<Integer> cateIds;
}
