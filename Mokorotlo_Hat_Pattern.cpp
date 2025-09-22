#include <iostream>

using namespace std;

int main() {
    int height;
	
	cout<<"Enter height: ";
	cin>>height;
	
	
    for (int i = 0; i < height; i++) {
        for (int j = 0; j < height; j++) {
            if (j >= height - i - 1 && j <= height + i - 1) {
                std::cout << "* ";
            } else {
                std::cout << " ";
            }
        }
        std::cout << std::endl;
    }

    return 0;
}
