package com.macro.mall.tiny.modules.risk.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.Date;

/**
 * 异常订单处理表
 * Created by macro on 2024/05/20.
 */
@Data
@EqualsAndHashCode(callSuper = false)
@TableName("exception_order_handle")
public class ExceptionOrderHandle {
    @TableId(value = "id", type = IdType.AUTO)
    private Long id;
    private Long orderId;
    private String orderSn;
    private Integer handleType;
    private Integer handleStatus;
    private Long handlerId;
    private String handlerName;
    private Date handleTime;
    private String remark;
}
