#include "json.h"
#include <unordered_map>
#include <string>

#include <android/log.h>

#define LOG_TAG "uwu nya"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)


size_t find_closing(std::string& str, size_t i, char opening, char closing){
	int open = 1;
	while(open){
		i = str.find_first_of("[]", i);
		if(i == std::string::npos) return 0;
		if(str[i] == '[') open++;
		if(str[i] == ']') open--;
		i++;
	}
	return i - 1;
}

bool Json::parse(std::string input){
	LOGI("parsing: %s", input.c_str());
	for(size_t i = 0; i < input.length(); i++){
		i = input.find_first_of("{", i);
		if(i == std::string::npos) return false;
	
		LOGI("{");
	
		while(i < input.length() && i != std::string::npos){	
			std::string key;
			std::string value;

			i = input.find_first_of("\"", i);
			if(i == std::string::npos){
				return true;
			};

			LOGI("\"");
	
			size_t opening = i = input.find_first_not_of("\"", i);
			if(i == std::string::npos) return false;
			i++;

			LOGI("	...");
	
			size_t closing = i = input.find_first_of("\"", i);
			if(i == std::string::npos) return false;

	
			key = input.substr(opening, closing - opening);

			LOGI("	%s", key.c_str());	
			LOGI("\"");
		
			i = input.find_first_of(":", i);
			if(i == std::string::npos) return false;

			LOGI(":");
				
			opening = i = input.find_first_not_of(" \n\t:", i);
			if(i == std::string::npos) return false;

			if(input[i] == '['){
				LOGI("[");
				i++;
				i = find_closing(input, i, '[', ']');
				if(i == 0) return false;
				i++;
				LOGI("]");
			}
		
			closing = i = input.find_first_of(", \n\t}", i);
			if(i == std::string::npos) return false;
				
			value = input.substr(opening, closing - opening);
			
			parsed[key] = value;

			LOGI("	%s", value.c_str());
			LOGI("	,");
	
			if(input[i] == '}'){
				LOGI("}");
				return true;
			}
		}	
		return true;
		
	}	
}
