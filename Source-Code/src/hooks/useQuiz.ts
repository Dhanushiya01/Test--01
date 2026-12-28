import { useMemo, useState } from 'react';
import { QUIZ_QUESTIONS } from '../data/quizQuestions';

export function useQuiz() {
  const questions = QUIZ_QUESTIONS;
  const [currentIndex, setCurrentIndex] = useState(0);
  const [answers, setAnswers] = useState<Record<string, number>>({});
  const [isFinished, setIsFinished] = useState(false);

  const currentQuestion = questions[currentIndex];
  const selectedOption = answers[currentQuestion.id];
  const hasAnsweredCurrent = selectedOption !== undefined;

  const score = useMemo(
    () =>
      questions.reduce((total, question) => {
        return answers[question.id] === question.correctIndex
          ? total + 1
          : total;
      }, 0),
    [answers, questions],
  );

  const answeredCount = Object.keys(answers).length;

  const selectOption = (optionIndex: number) => {
    setAnswers((prev) => ({ ...prev, [currentQuestion.id]: optionIndex }));
  };

  const goNext = () => {
    if (currentIndex < questions.length - 1) {
      setCurrentIndex((prev) => prev + 1);
    } else {
      setIsFinished(true);
    }
  };

  const goPrevious = () => {
    if (currentIndex > 0) {
      setCurrentIndex((prev) => prev - 1);
    }
  };

  const restartQuiz = () => {
    setCurrentIndex(0);
    setAnswers({});
    setIsFinished(false);
  };

  return {
    questions,
    totalQuestions: questions.length,
    currentIndex,
    currentQuestion,
    selectedOption,
    hasAnsweredCurrent,
    answeredCount,
    score,
    isFinished,
    selectOption,
    goNext,
    goPrevious,
    restartQuiz,
  };
}
