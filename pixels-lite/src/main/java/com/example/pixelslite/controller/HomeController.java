package com.example.pixelslite.controller;

import com.example.pixelslite.service.ImageService;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.util.FileCopyUtils;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.io.InputStream;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;

@Controller
public class HomeController {

    @Autowired
    private ImageService imageService;

    @GetMapping({"/", "/home"})
    public String home(Model model) {
        model.addAttribute("categories", imageService.categories());
        return "index";
    }

    @GetMapping("/category/{name}")
    public String category(@PathVariable("name") String name, Model model) {
        List<String> images = imageService.listByCategory(name);
        model.addAttribute("category", name);
        model.addAttribute("images", images);
        return "category";
    }

    @GetMapping("/search")
    public String search(@RequestParam(name = "q", required = false) String q, Model model) {
        List<String> results = imageService.search(q);
        model.addAttribute("query", q);
        model.addAttribute("results", results);
        return "search";
    }

    // Force download endpoint for files within classpath static/images
    @GetMapping("/download")
    public void download(@RequestParam("path") String path, HttpServletResponse response) throws IOException {
        // Sanitize and restrict to images folder
        if (path == null || !path.startsWith("/images/")) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid path");
            return;
        }
        String cp = "static" + path; // classpath:/static/images/...
        Resource resource = new ClassPathResource(cp);
        if (!resource.exists()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        String filename = resource.getFilename();
        if (filename == null) filename = "wallpaper";
        response.setHeader(HttpHeaders.CONTENT_DISPOSITION,
                "attachment; filename="" + URLEncoder.encode(filename, StandardCharsets.UTF_8) + """);
        response.setContentType(MediaType.APPLICATION_OCTET_STREAM_VALUE);
        try (InputStream in = resource.getInputStream()) {
            FileCopyUtils.copy(in, response.getOutputStream());
        }
    }
}
