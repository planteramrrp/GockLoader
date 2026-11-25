#include "helper.h"
#include <fstream>
#include <sstream>
#include <string>
#include <android/log.h>

#define LOG_TAG "uwu nya"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)

namespace helper{

std::string read(std::string addr){
	std::ifstream input(addr);
	if(!input.is_open()) return "";

	std::stringstream buf;
	buf << input.rdbuf();
		
	std::string contents = buf.str();
	LOGI("read %s...", contents.c_str());
	input.close();

	return contents;
}
void write(std::string addr, std::string text){
	std::ofstream output(addr);
	if(!output.is_open()) return;

	output << text;

	output.close();
	return;
}
std::string normalize(std::string base, std::string addr){
	std::string normalized;
	if(addr[0] == '.' && addr[1] == '/'){
	    LOGI("TODO: implement ./ ../ caller relative addressing and /");
	    return base.c_str();
	} else {
	    normalized = base + "/" + addr;
	}
	return normalized;
}
std::string parent(std::string addr){
	size_t slash = addr.find_last_of("/");
	// parent("/") ??
	std::string formatted = addr.substr(0, slash);
	return formatted;
}
std::string name(std::string addr){
	size_t slash = addr.find_last_of("/");
	// name("/") ??
	std::string formatted = addr.substr(slash + 1, std::string::npos);
	LOGI("%s", formatted.c_str());
	return formatted;
}
bool exists(std::string addr){
	std::ifstream f(addr);
	return f.good();
}

}
