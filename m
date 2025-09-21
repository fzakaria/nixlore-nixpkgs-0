From: "PukPukov" <PukPukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Java LTS branches
Date: Sun, 21 Sep 2025 17:42:27 +0000
Message-ID: <445019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445019
X-GitHub-Login: PukPukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some JDK vendors offer LTS. For example, there is Oracle JDK LTS, Temurin LTS and Oracle' GraalVM LTS. However, this is almost completely not represented in nixpkgs now. This is rather big issue since in Java world LTS often considered primary, almost the only option.

Currently this affects three packages: jdk, temurin-bin and graalvm-oracle (specifically 21).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445019
