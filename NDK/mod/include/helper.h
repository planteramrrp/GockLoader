#pragma once
#include <string>

namespace helper{
void write(std::string addr, std::string text);
std::string read(std::string addr);
bool exists(std::string addr);
std::string normalize(std::string base, std::string addr);
std::string parent(std::string addr);
std::string name(std::string addr);
}
