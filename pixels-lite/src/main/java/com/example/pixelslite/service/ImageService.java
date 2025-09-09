package com.example.pixelslite.service;

import org.springframework.core.io.Resource;
import org.springframework.core.io.support.PathMatchingResourcePatternResolver;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class ImageService {

    private static final List<String> ALLOWED_EXT = Arrays.asList(".jpg", ".jpeg", ".png", ".webp");

    public List<String> categories() {
        return Arrays.asList("cars", "wild-animals", "bikes", "city");
    }

    public List<String> listByCategory(String category) {
        if (!categories().contains(category)) return new ArrayList<>();

        String pattern = "classpath:/static/images/" + category + "/*";
        PathMatchingResourcePatternResolver resolver = new PathMatchingResourcePatternResolver();
        try {
            Resource[] resources = resolver.getResources(pattern);
            return Arrays.stream(resources)
                    .map(r -> {
                        try {
                            String filename = r.getFilename();
                            if (filename == null) return null;
                            return "/images/" + category + "/" + filename;
                        } catch (Exception e) {
                            return null;
                        }
                    })
                    .filter(path -> path != null && hasAllowedExt(path))
                    .sorted()
                    .collect(Collectors.toList());
        } catch (IOException e) {
            return new ArrayList<>();
        }
    }

    public List<String> search(String query) {
        if (query == null || query.isBlank()) return new ArrayList<>();
        String q = query.toLowerCase();
        List<String> results = new ArrayList<>();
        for (String cat : categories()) {
            for (String path : listByCategory(cat)) {
                String filename = path.substring(path.lastIndexOf('/') + 1).toLowerCase();
                if (filename.contains(q) || cat.contains(q)) {
                    results.add(path);
                }
            }
        }
        return results;
    }

    private static boolean hasAllowedExt(String path) {
        String lower = path.toLowerCase();
        return ALLOWED_EXT.stream().anyMatch(lower::endsWith);
    }
}
