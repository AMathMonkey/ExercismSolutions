#include <array>
#include <string>
#include <vector>

// Round down all provided student scores.
std::vector<int> round_down_scores(std::vector<double> student_scores) {
    std::vector<int> result;
    for (const double& score : student_scores) result.emplace_back(static_cast<int>(score));
    return result;
}

// Count the number of failing students out of the group provided.
int count_failed_students(std::vector<int> student_scores) {
    int result = 0;
    for (const int& score : student_scores) if (score <= 40) ++result;
    return result;
}

// Create a list of grade thresholds based on the provided highest grade.
std::array<int, 4> letter_grades(int highest_score) {
    int interval = (highest_score - 40) / 4;
    return {41, 41 + interval, 41 + 2 * interval, 41 + 3 * interval};
}

// Organize the student's rank, name, and grade information in ascending order.
std::vector<std::string> student_ranking(
    std::vector<int> student_scores, std::vector<std::string> student_names) {
    std::vector<std::string> result;
    for (size_t i{}, len{student_scores.size()}; i < len; ++i) {
        std::string s;
        s.append(std::to_string(i + 1)).append(". ")
            .append(student_names[i]).append(": ")
            .append(std::to_string(student_scores[i]));
        result.push_back(std::move(s));
    }
    return result;
}

// Create a string that contains the name of the first student to make a perfect
// score on the exam.
std::string perfect_score(std::vector<int> student_scores,
                          std::vector<std::string> student_names) {
    for (size_t i{}, len{student_scores.size()}; i < len; ++i) 
        if (student_scores[i] == 100) return student_names[i];
    return "";
}
