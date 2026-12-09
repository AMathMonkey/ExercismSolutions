#include "secret_handshake.h"

using std::vector, std::string, std::reverse;

namespace secret_handshake {
    vector<string> commands(int i) {
        vector<string> result;
        if (i & 1) result.push_back("wink");
        if (i & 2) result.push_back("double blink");
        if (i & 4) result.push_back("close your eyes");
        if (i & 8) result.push_back("jump");
        if (i & 16) reverse(result.begin(), result.end());
        return result;
    }
}  // namespace secret_handshake
