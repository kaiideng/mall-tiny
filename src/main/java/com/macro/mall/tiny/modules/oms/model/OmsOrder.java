package com.macro.mall.tiny.modules.oms.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 订单表
 * Created by macro on 2024/05/20.
 */
@Data
@EqualsAndHashCode(callSuper = false)
@TableName("oms_order")
public class OmsOrder {
    @TableId(value = "id", type = IdType.AUTO)
    private Long id;
    private Long memberId;
    private String orderSn;
    private Date createTime;
    private String memberUsername;
    private BigDecimal totalAmount;
    private BigDecimal payAmount;
    private BigDecimal freightAmount;
    private Integer status;
    private Integer orderType;
    private String deliveryCompany;
    private String deliverySn;
    private Date deliveryTime;
    private Date receiveTime;
    private Date commentTime;
    private Date modifyTime;
    private String receiverName;
    private String receiverPhone;
    private String receiverPostCode;
    private String receiverProvince;
    private String receiverCity;
    private String receiverRegion;
    private String receiverDetailAddress;
    private String note;
    private Integer deleteStatus;
    private String paymentTime;
    private String payType;
    private String sourceType;
    private String integrationAmount;
    private String couponAmount;
    private String growth;
    private String promotionInfo;
    private String billType;
    private String billHeader;
    private String billContent;
    private String billReceiverPhone;
    private String billReceiverEmail;
    private Integer autoConfirmDay;
    private Integer integration;
    private Integer couponId;
    private String receiverKeyword;
    private String notePictures;
    private String confirmStatus;
    private String receiverAddress;
    private String paymentMethod;
    private String deviceInfo;
    private String ip;
    private Integer riskStatus;
    private String riskRemark;
    private Integer exceptionStatus;
    private String exceptionRemark;
}