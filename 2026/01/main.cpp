#include <algorithm>
#include <fstream>
#include <map>
#include <print>
#include <string>
#include <vector>

int main() {
  std::ifstream file("input.txt");
  std::string line;
  std::vector<int> input;
  int p1{1}, p2{1};

  while (std::getline(file, line)) {
    input.emplace_back(std::stoi(line));
  }

  std::map<int, int> m;

  for (auto &i : input) {
    if (m.contains(i)) {
      int cur = m.at(i);
      cur++;
      m.insert_or_assign(i, cur);
    } else {
      m.insert({i, 0});
    }
  }

  std::vector<std::pair<int, int>> v(m.begin(), m.end());

  std::sort(v.begin(), v.end(),
            [](const auto &a, const auto &b) { return a.second < b.second; });

  std::vector<std::pair<int, int>> lc;
  std::vector<std::pair<int, int>> mc;

  std::move(v.begin(), v.begin() + 3, std::back_inserter(lc));
  std::move(v.end() - 3, v.end(), std::back_inserter(mc));

  for (auto &[k, _] : mc)
    p1 *= k;

  for (auto &[k, _] : lc)
    p2 *= k;


  // p1: 36376469
  // p2: 284762202
  std::println("p1: {}, p2: {}", p1, p2);
}
