#!/bin/bash
# Install Flutter and build web
git clone https://github.com/flutter/flutter.git -b stable --depth 1
./flutter/bin/flutter config --enable-web
./flutter/bin/flutter build web --release
