package com.qingge.springboot.controller;

import cn.hutool.core.date.DateUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.qingge.springboot.common.Result;
import com.qingge.springboot.entity.Store;
import com.qingge.springboot.service.IStoreService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

/**
 * 爱心商户管理
 */
@RestController
@RequestMapping("/store")
public class StoreController {

    @Resource
    private IStoreService storeService;

    // 前台：商户列表（仅展示已审核通过的）
    @GetMapping("/front/list")
    public Result frontList(@RequestParam(defaultValue = "1") Integer pageNum,
                            @RequestParam(defaultValue = "10") Integer pageSize,
                            @RequestParam(required = false) String type) {
        QueryWrapper<Store> qw = new QueryWrapper<>();
        qw.eq("status", "approved");
        if (type != null && !type.isEmpty()) {
            qw.eq("type", type);
        }
        qw.orderByDesc("badge_level", "view_count");
        Page<Store> page = storeService.page(new Page<>(pageNum, pageSize), qw);
        return Result.success(page);
    }

    // 前台：商户详情
    @GetMapping("/front/{id}")
    public Result frontDetail(@PathVariable Integer id) {
        Store store = storeService.getById(id);
        if (store != null) {
            store.setViewCount(store.getViewCount() + 1);
            storeService.updateById(store);
        }
        return Result.success(store);
    }

    // 后台：商户审核列表
    @GetMapping
    public Result list(@RequestParam(defaultValue = "1") Integer pageNum,
                       @RequestParam(defaultValue = "10") Integer pageSize,
                       @RequestParam(required = false) String name) {
        QueryWrapper<Store> qw = new QueryWrapper<>();
        if (name != null && !name.isEmpty()) {
            qw.like("name", name);
        }
        qw.orderByDesc("id");
        return Result.success(storeService.page(new Page<>(pageNum, pageSize), qw));
    }

    // 商户入驻申请
    @PostMapping
    public Result apply(@RequestBody Store store) {
        store.setStatus("pending");
        store.setViewCount(0);
        store.setCreateTime(DateUtil.now());
        storeService.save(store);
        return Result.success();
    }

    // 后台：审核商户
    @PutMapping("/audit/{id}")
    public Result audit(@PathVariable Integer id,
                        @RequestParam String status,
                        @RequestParam(required = false) String badgeLevel) {
        Store store = storeService.getById(id);
        store.setStatus(status);
        if (badgeLevel != null) {
            store.setBadgeLevel(badgeLevel);
        }
        storeService.updateById(store);
        return Result.success();
    }

    @PutMapping
    public Result update(@RequestBody Store store) {
        storeService.updateById(store);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Integer id) {
        storeService.removeById(id);
        return Result.success();
    }
}
