#include <iostream>
#include <string>

int main() {
    std::string input;

    std::cout << "🤖 Hello! I'm a simple C++ bot. Type something:\n";

    while (true) {
        std::cout << "You: ";
        std::getline(std::cin, input);

        // Convert input to lowercase for easier matching (optional)
        for (auto &c : input) c = tolower(c);

        if (input == "hi" || input == "hello") {
            std::cout << "Bot: Hey there! 👋\n";
        } else if (input == "how are you?") {
            std::cout << "Bot: I'm just code, but I'm running smoothly!\n";
        } else if (input == "bye") {
            std::cout << "Bot: Goodbye! 👋 Have a great day!\n";
            break;
        } else {
            std::cout << "Bot: I'm not sure how to respond to that.\n";
        }
    }

    return 0;
}