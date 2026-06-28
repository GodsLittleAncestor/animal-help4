package com.qingge.springboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("sys_store")
public class Store {
    @TableId(type = IdType.AUTO)
    private Integer id;
    private String name;
    private String type;        // 宠物医院 / 宠物店 / 商超 / 其他
    private String phone;
    private String address;
    private String latitude;
    private String longitude;
    private String logo;
    private String cover;
    private String description;
    private String services;    // 提供的服务（JSON字符串）
    private String businessHours;
    private String status;      // pending / approved / rejected
    private String badgeLevel;  // 公益标识等级：gold / silver / bronze
    private Integer userId;     // 商户管理员用户ID
    private Integer viewCount;
    private String createTime;
}
