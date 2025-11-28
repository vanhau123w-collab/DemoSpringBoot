package test.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.*;
import test.demo.entity.Video;
import test.demo.services.CategoryService;
import test.demo.services.VideoService;

import java.util.UUID;

@Controller
@RequestMapping("admin/videos")
public class VideoController {

    @Autowired VideoService videoService;
    @Autowired CategoryService categoryService; 

    @RequestMapping("")
    public String list(ModelMap model) {
        model.addAttribute("videos", videoService.findAll());
        return "admin/videos/list";
    }

    @GetMapping("add")
    public String add(ModelMap model) {
        Video video = new Video();
        video.setVideoId(UUID.randomUUID().toString().substring(0, 8)); 
        model.addAttribute("video", video);
        
        model.addAttribute("categories", categoryService.findAll());
        
        return "admin/videos/addOrEdit";
    }

    @PostMapping("saveOrUpdate")
    public String save(ModelMap model, @ModelAttribute("video") Video video) {
        videoService.save(video);
        return "redirect:/admin/videos";
    }
    
    // ... Các hàm edit/delete làm tương tự Category
}