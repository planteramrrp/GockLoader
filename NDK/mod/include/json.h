#pragma once
#include <string>
#include <unordered_map>

struct Json {
	std::unordered_map<std::string, std::string> parsed;
	bool parse(std::string input);
};
