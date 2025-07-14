package com.quiz.java.service;

import com.quiz.java.entity.Question;
import com.quiz.java.repository.QuestionRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class QuizService {
    private final QuestionRepository questionRepo;

    public QuizService(QuestionRepository questionRepo) {
        this.questionRepo = questionRepo;
    }

    /** 取前 5 題（此範例固定 5 題，可依需求改隨機或分頁） */
    public List<Question> getQuiz() {
        return questionRepo.findAll().stream().limit(5).toList();
    }

    /** 計算得分 */
    public int grade(java.util.Map<Long, Long> answers) {
        return (int) answers.entrySet().stream()
                .filter(e -> questionRepo.findById(e.getKey())
                        .flatMap(q -> q.getOptions().stream()
                                .filter(o -> o.getId().equals(e.getValue()) && o.isCorrect())
                                .findFirst())
                        .isPresent())
                .count();
    }
}