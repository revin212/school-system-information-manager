import { execSync } from "node:child_process";
import fs from "node:fs";
import path from "node:path";

const rootDir = process.cwd();
const webDir = path.join(rootDir, "apps", "web");
const apiDir = path.join(rootDir, "apps", "api");
const bundleDir = path.join(rootDir, "cpanel-bundle");

function run(cmd, cwd, extraEnv = {}) {
  console.log(`\n> [${path.basename(cwd)}] ${cmd}`);
  execSync(cmd, {
    cwd,
    stdio: "inherit",
    env: { ...process.env, ...extraEnv },
  });
}

run("npm run build", webDir, {
  VITE_API_BASE_URL: "/",
  VITE_USE_MOCK: "false",
});
run("npm run build", apiDir);

fs.rmSync(bundleDir, { recursive: true, force: true });
fs.mkdirSync(bundleDir, { recursive: true });

fs.cpSync(path.join(apiDir, "dist"), path.join(bundleDir, "dist"), {
  recursive: true,
});
fs.cpSync(path.join(webDir, "dist"), path.join(bundleDir, "public"), {
  recursive: true,
});
if (fs.existsSync(path.join(apiDir, "drizzle"))) {
  fs.cpSync(path.join(apiDir, "drizzle"), path.join(bundleDir, "drizzle"), {
    recursive: true,
  });
}
fs.copyFileSync(
  path.join(apiDir, "package.json"),
  path.join(bundleDir, "package.json")
);
if (fs.existsSync(path.join(apiDir, "package-lock.json"))) {
  fs.copyFileSync(
    path.join(apiDir, "package-lock.json"),
    path.join(bundleDir, "package-lock.json")
  );
}

console.log("\nPrepared cPanel bundle at:", bundleDir);
console.log(
  "Next step: zip the CONTENTS of cpanel-bundle/ (dist/index.js at zip root) and upload to cPanel."
);

