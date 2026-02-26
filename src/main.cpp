#include <iostream>
#include <string>
#include <vector>
#include "boomAES.hpp"

using namespace std;

void printUsage(const char* progName) {
  cout << "Usage: " << progName << " --rounds <num> --key <size>" << endl;
  cout << "Options:" << endl;
  cout << "  --rounds <num>   Number of rounds (e.g., 10, 12)" << endl;
  cout << "  --key <size>     Key size in bits (128, 192, or 256)" << endl;
}

int main(int argc, char const *argv[]) {
  int rounds = -1;
  int keySize = -1;

  for (int i = 1; i < argc; i++) {
      string arg = argv[i];
      if (arg == "--rounds" && i + 1 < argc) {
          rounds = stoi(argv[++i]);
      } else if (arg == "--key" && i + 1 < argc) {
          keySize = stoi(argv[++i]);
      } else {
          printUsage(argv[0]);
          return 1;
      }
  }

  if (rounds == -1 || keySize == -1) {
      cout << "Error: Missing required parameters." << endl;
      printUsage(argv[0]);
      return 1;
  }

  cout << "Target: AES-" << keySize << " with " << rounds << " rounds." << endl;

  modelAES(rounds, keySize);

  return 0;
}