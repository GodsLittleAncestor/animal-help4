package com.qingge.springboot.controller;

import cn.hutool.core.date.DateUtil;
import cn.hutool.poi.excel.ExcelUtil;
import cn.hutool.poi.excel.ExcelReader;
import cn.hutool.poi.excel.ExcelWriter;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.ServletOutputStream;
import java.net.URLEncoder;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.qingge.springboot.config.interceptor.AuthAccess;
import org.springframework.web.bind.annotation.*;
import javax.annotation.Resource;
import java.io.InputStream;
import java.util.List;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.qingge.springboot.common.Result;
import org.springframework.web.multipart.MultipartFile;
import com.qingge.springboot.entity.User;
import com.qingge.springboot.utils.TokenUtils;

import com.qingge.springboot.service.IAnimalService;
import com.qingge.springboot.entity.Animal;

import org.springframework.web.bind.annotation.RestController;

/**
 * <p>
 *  前端控制器
 * </p>
 *
 * @author 
 * @since 2022-04-02
 */
@RestController
@RequestMapping("/animal")
public class AnimalController {

    @Resource
    private IAnimalService animalService;

    private final String now = DateUtil.now();

    // 新增或者更新
    @PostMapping
    public Result save(@RequestBody Animal animal) {
        animalService.saveOrUpdate(animal);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Integer id) {
        animalService.removeById(id);
        return Result.success();
    }

    @PostMapping("/del/batch")
    public Result deleteBatch(@RequestBody List<Integer> ids) {
        animalService.removeByIds(ids);
        return Result.success();
    }

    @GetMapping
    public Result findAll() {
        return Result.success(animalService.list());
    }

    @GetMapping("/{id}")
    public Result findOne(@PathVariable Integer id) {
        return Result.success(animalService.getById(id));
    }

    @AuthAccess
    @GetMapping("/page/user")
    public Result findPage(@RequestParam(defaultValue = "") String name,
                           @RequestParam Integer pageNum,
                           @RequestParam Integer pageSize) {
        QueryWrapper<Animal> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc("id");
        if (!"".equals(name)) {
            queryWrapper.like("nickname", name);
        }
        queryWrapper.eq("adopt", "可领养");
        return Result.success(animalService.page(new Page<>(pageNum, pageSize), queryWrapper));
    }

    @AuthAccess
    @GetMapping("/page")
    public Result findPage(@RequestParam(defaultValue = "") String name,
                           @RequestParam(defaultValue = "") String adopt,
                           @RequestParam Integer pageNum,
                           @RequestParam Integer pageSize) {
        QueryWrapper<Animal> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc("id");
        if (!"".equals(name)) {
            queryWrapper.like("nickname", name);
        }
        if (!"".equals(adopt)) {
            queryWrapper.eq("adopt", adopt);
        }
        return Result.success(animalService.page(new Page<>(pageNum, pageSize), queryWrapper));
    }

    // ===== 商户端接口 =====

    // 前台：查看某商户的猫咪
    @AuthAccess
    @GetMapping("/store/{storeId}")
    public Result findStoreAnimals(@PathVariable Integer storeId,
                                   @RequestParam Integer pageNum,
                                   @RequestParam Integer pageSize) {
        QueryWrapper<Animal> qw = new QueryWrapper<>();
        qw.eq("store_id", storeId).eq("is_active", 1).orderByDesc("id");
        return Result.success(animalService.page(new Page<>(pageNum, pageSize), qw));
    }

    // 商户后台：我的猫咪
    @GetMapping("/merchant/page")
    public Result myAnimals(@RequestParam Integer pageNum,
                            @RequestParam Integer pageSize) {
        User user = getUser();
        QueryWrapper<Animal> qw = new QueryWrapper<>();
        qw.eq("store_id", user.getId()).orderByDesc("id");
        return Result.success(animalService.page(new Page<>(pageNum, pageSize), qw));
    }

    // 商户发布/编辑猫咪
    @PostMapping("/merchant")
    public Result merchantSave(@RequestBody Animal animal) {
        User user = getUser();
        animal.setStoreId(user.getId());
        if (animal.getIsActive() == null) animal.setIsActive(1);
        animalService.saveOrUpdate(animal);
        return Result.success();
    }

    // 商户删除
    @DeleteMapping("/merchant/{id}")
    public Result merchantDelete(@PathVariable Integer id) {
        animalService.removeById(id);
        return Result.success();
    }

    // 商户上下架切换
    @PutMapping("/merchant/toggle/{id}")
    public Result merchantToggle(@PathVariable Integer id) {
        Animal animal = animalService.getById(id);
        animal.setIsActive(animal.getIsActive() != null && animal.getIsActive() == 1 ? 0 : 1);
        animalService.updateById(animal);
        return Result.success(animal);
    }

    /**
     * 导出接口
     */
    @GetMapping("/export")
    public void export(HttpServletResponse response) throws Exception {
        // 从数据库查询出所有的数据
        List<Animal> list = animalService.list();
        // 在内存操作，写出到浏览器
        ExcelWriter writer = ExcelUtil.getWriter(true);

        // 一次性写出list内的对象到excel，使用默认样式，强制输出标题
        writer.write(list, true);

        // 设置浏览器响应的格式
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;charset=utf-8");
        String fileName = URLEncoder.encode("Animal信息表", "UTF-8");
        response.setHeader("Content-Disposition", "attachment;filename=" + fileName + ".xlsx");

        ServletOutputStream out = response.getOutputStream();
        writer.flush(out, true);
        out.close();
        writer.close();

        }

    /**
     * excel 导入
     * @param file
     * @throws Exception
     */
    @PostMapping("/import")
    public Result imp(MultipartFile file) throws Exception {
        InputStream inputStream = file.getInputStream();
        ExcelReader reader = ExcelUtil.getReader(inputStream);
        // 通过 javabean的方式读取Excel内的对象，但是要求表头必须是英文，跟javabean的属性要对应起来
        List<Animal> list = reader.readAll(Animal.class);

        animalService.saveBatch(list);
        return Result.success();
    }

    private User getUser() {
        return TokenUtils.getCurrentUser();
    }

}

