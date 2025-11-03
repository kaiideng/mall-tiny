package com.macro.mall.tiny.modules.risk.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.Date;

/**
 * 风控日志表
 * Created by macro on 2024/05/20.
 */
@Data
@EqualsAndHashCode(callSuper = false)
@TableName("risk_control_log")
public class RiskControlLog {
    @TableId(value = "id", type = IdType.AUTO)
    private Long id;
    private Long orderId;
    private String orderSn;
    private Long ruleId;
    private String ruleCode;
    private String ruleName;
    private Integer riskLevel;
    private Integer handleType;
    private String riskContent;
    private String handleResult;
    private Integer status;
    private Date createTime;
    private String operator;
    private String remark;
}
