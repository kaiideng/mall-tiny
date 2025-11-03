package com.macro.mall.tiny.modules.risk.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.Date;

/**
 * 风控规则表
 * Created by macro on 2024/05/20.
 */
@Data
@EqualsAndHashCode(callSuper = false)
@TableName("risk_control_rule")
public class RiskControlRule {
    @TableId(value = "id", type = IdType.AUTO)
    private Long id;
    private String ruleName;
    private String ruleCode;
    private Integer ruleType;
    private String ruleExpression;
    private Integer riskLevel;
    private Integer handleType;
    private String description;
    private Integer status;
    private Date createTime;
    private Date updateTime;
    private Long createBy;
    private Long updateBy;
}
