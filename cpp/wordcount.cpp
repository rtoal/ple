#include <algorithm>
#include <cctype>
#include <iostream>
#include <map>
#include <regex>
#include <string>

int main() {
  const std::regex word_pattern("[a-z']+");
  std::map<std::string, int> counts;

  std::string line;
  while (std::getline(std::cin, line)) {
    std::transform(line.begin(), line.end(), line.begin(),
      [](unsigned char c) { return std::tolower(c); });
    for (std::sregex_iterator it(line.begin(), line.end(), word_pattern), end; it != end; ++it) {
      counts[it->str()]++;
    }
  }

  for (const auto& [word, count] : counts) {
    std::cout << word << " " << count << '\n';
  }
}
