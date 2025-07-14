package com.quiz.java.controller;

import com.quiz.java.service.QuizService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import java.util.HashMap;
import java.util.Map;

@Controller
public class QuizController {
    private final QuizService quizService;
    public QuizController(QuizService quizService) { this.quizService = quizService; }

    @GetMapping("/")
    public String showQuiz(Model model) {
        model.addAttribute("questions", quizService.getQuiz());
        return "quiz";
    }

    @PostMapping("/submit")
    public String submit(HttpServletRequest request, Model model) {
        Map<Long, Long> answers = new HashMap<>();
        request.getParameterMap().forEach((k, v) -> {
            if (k.startsWith("q_")) {
                Long qId = Long.valueOf(k.substring(2));
                Long optId = Long.valueOf(v[0]);
                answers.put(qId, optId);
            }
        });
        int score = quizService.grade(answers);
        model.addAttribute("questions", quizService.getQuiz());
        model.addAttribute("score", score);
        return "quiz";
    }
}
