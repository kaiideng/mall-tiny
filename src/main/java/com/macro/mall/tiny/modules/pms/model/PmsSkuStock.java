package com.macro.mall.tiny.modules.pms.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.math.BigDecimal;

/**
 * 商品库存表
 * Created by macro on 2024/05/20.
 */
@Data
@EqualsAndHashCode(callSuper = false)
@TableName("pms_sku_stock")
public class PmsSkuStock {
    @TableId(value = "id", type = IdType.AUTO)
    private Long id;
    private Long productId;
    private String skuCode;
    private Integer stock;
    private Integer lowStock;
    private BigDecimal price;
    private Integer promotionPrice;
    private Integer giftGrowth;
    private Integer giftIntegration;
    private String sp1;
    private String sp2;
    private String sp3;
    private String pic;
    private Integer sale;
    private Integer lockedStock;
}
