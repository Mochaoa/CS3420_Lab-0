#include <iostream>
using namespace std;

int main() {
    int litres;
    cout << "Enter the quantity of grains in litres: ";
    cin >> litres;

    int makokopo = litres / 20;   // number of 20L containers
    int remainder = litres % 20;  // leftover litres

    cout << makokopo << " Makokopo, Remaining litres: " << remainder << endl;

    return 0;
}