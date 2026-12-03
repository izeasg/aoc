#include <fstream>
#include <map>
#include <print>
#include <string>

int main() {
  std::ifstream file("input.txt");
  std::string line;
  std::string input;
  int p1{0}, p2{0};

  while (std::getline(file, line)) {
    input = line;
  }

  std::string p{"roygbv"};
  int prev_pos{0};
  std::map<char, int> m;

  for (const auto &c : input) {
    auto pos = p.find(c);

    if (pos == prev_pos)
      p1 += p.size();
    else if (pos > prev_pos)
      p1 += pos - prev_pos;
    else if (pos < prev_pos)
      p1 += pos + (p.size() - prev_pos);

    prev_pos = pos;

    if (m.contains(c)) {
      auto v = m.at(c);
      v++;
      m.insert_or_assign(c, v);
    } else
      m.insert_or_assign(c, 1);
  }

  for (const auto &[k, v] : m)
    p2 += (v - 1) * 6;

  p2 += m.size() * 5;

  // p1: 3527
  // p2: 5851
  std::println("p1: {}, p2: {}", p1, p2);
}
