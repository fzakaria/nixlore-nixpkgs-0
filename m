From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] beam.interpreters.erlang_29: 29.0.1 -> 29.0.2
Date: Wed, 10 Jun 2026 22:18:07 +0000
Message-ID: <530528.patch.8ff3978d5fc0@nixpkgs.nixlore.dev>
In-Reply-To: <530528@nixpkgs.nixlore.dev>
References: <530528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530528/commits/8ff3978d5fc0a69fbff0e6ac2b8f378245e2c352
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-29.0.2
(cherry picked from commit 9f43129802d95cb4ef9463eec18ddf95bcea9523)
---
 pkgs/development/interpreters/erlang/29.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/29.nix b/pkgs/development/interpreters/erlang/29.nix
index e3c2fbd2a90e..550183d18a9a 100644
--- a/pkgs/development/interpreters/erlang/29.nix
+++ b/pkgs/development/interpreters/erlang/29.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "29.0.1";
-  hash = "sha256-0I82VBCgA8KfdNYkNWyqcH+f0Kc6al11BAErtxfVDZo=";
+  version = "29.0.2";
+  hash = "sha256-6tpe+jCOC1V2SOPMH1J8DHVXQqR4pqEjIiAcSitn8Hc=";
 }
