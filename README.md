This demos that secrets defined in dart files should be optimized out with a compile time environment variable definition:

```
➜  dart-define-optimized-out git:(main) ✗ ./test.sh
+ dart compile exe main.dart
Generated: /Users/alex/misc/dart-define-optimized-out/main.exe
+ strings - main.exe
+ grep DEV
DEVDEVDEVDEVDEVDEVDEVDEVDEV
+ strings - main.exe
+ grep PROD
%s(true) is not supported in a PRODUCT build
VM Service is not supported in PRODUCT mode.
+ dart compile exe -D ENVIRONMENT=production main.dart
Generated: /Users/alex/misc/dart-define-optimized-out/main.exe
+ strings - main.exe
+ grep DEV
+ strings - main.exe
+ grep PROD
%s(true) is not supported in a PRODUCT build
VM Service is not supported in PRODUCT mode.
PRODPRODPRODPRODPRODPRODPROD
```
