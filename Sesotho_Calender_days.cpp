#include <iostream>
using namespace std;

int main() {
    int digit;
    cout << "Enter a digit [1-7] to find the corresponding Sesotho month: ";
    cin >> digit;

    string months[] = {"Pherekhong","Hlakola","Hlakubele","Mesa","Mots'eanong","Phuptjane","Phupu"};

    if (digit >= 1 && digit <= 7) {
        cout << months[digit - 1] << endl;
    } else {
        cout << "Invalid input" << endl;
    }

    return 0;
}
