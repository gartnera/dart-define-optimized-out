const String environment = String.fromEnvironment('ENVIRONMENT');

void main() {
  if (environment == "production") {
    print("PRODPRODPRODPRODPRODPRODPROD");
  } else {
    print("DEVDEVDEVDEVDEVDEVDEVDEVDEV");
  }
}
