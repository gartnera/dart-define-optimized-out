#!/bin/bash

set -x


dart compile exe main.dart
strings - main.exe | grep DEV
strings - main.exe | grep PROD

dart compile exe -D ENVIRONMENT=production main.dart
strings - main.exe | grep DEV
strings - main.exe | grep PROD
