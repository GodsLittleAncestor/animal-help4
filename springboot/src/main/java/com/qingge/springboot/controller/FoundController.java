package com.qingge.springboot.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.qingge.springboot.common.Result;
import com.qingge.springboot.entity.Animal;
import com.qingge.springboot.service.IAnimalService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

/**
 * 流浪动物发现（前台展示用）
 */
@RestController
@RequestMapping("/found")
public class FoundController {

    @Resource
    private IAnimalService animalService;

    @GetMapping("/page")
    public Result page(@RequestParam Integer pageNum,
                       @RequestParam Integer pageSize,
                       @RequestParam(defaultValue = "") String search) {
        QueryWrapper<Animal> qw = new QueryWrapper<>();
        if (search != null && !search.isEmpty()) {
            qw.like("nickname", search).or().like("type", search);
        }
        qw.orderByDesc("id");
        return Result.success(animalService.page(new Page<>(pageNum, pageSize), qw));
    }

    @GetMapping
    public Result list() {
        return Result.success(animalService.list());
    }

    @GetMapping("/{id}")
    public Result detail(@PathVariable Integer id) {
        return Result.success(animalService.getById(id));
    }
}
