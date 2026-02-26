#!/usr/bin/env node

const [, , ...args] = process.argv;

if (args.includes("--help") || args.includes("-h")) {
  console.log("Usage: PACKAGE_NAME [options]");
  console.log("");
  console.log("Options:");
  console.log("  -h, --help     Show help");
  console.log("  -v, --version  Show version");
  process.exit(0);
}

if (args.includes("--version") || args.includes("-v")) {
  console.log("0.1.0");
  process.exit(0);
}

console.log("Hello from PROJECT_NAME!");
