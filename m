From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] beam28Packages.erlang: 28.5.0.9 -> 28.5.0.10
Date: Wed, 09 Dec 2026 21:53:36 +0000
Message-ID: <600039.patch.3f5467503952@nixpkgs.nixlore.dev>
In-Reply-To: <600039@nixpkgs.nixlore.dev>
References: <600039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600039/commits/3f546750395297dd2c72a81cd7803257a39b9919
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erlang/otp/compare/OTP-28.5.0.9...OTP-28.5.0.10

Changelog: https://github.com/erlang/otp/releases/tag/OTP-28.5.0.10
(cherry picked from commit 6d2209747d85fd0dca2e615f427c178d01701630)
---
 pkgs/development/interpreters/erlang/28.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/28.nix b/pkgs/development/interpreters/erlang/28.nix
index fe1ef2c6bb0f..9ed7b58cc78a 100644
--- a/pkgs/development/interpreters/erlang/28.nix
+++ b/pkgs/development/interpreters/erlang/28.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "28.5.0.9";
-  hash = "sha256-B1WaKO6qCSn/P+c8vShivC1LoRXV/AHGtlG7M7jwWIk=";
+  version = "28.5.0.10";
+  hash = "sha256-tB5sO++NGkFfU3rJrPNThhmOcmtPjlVgbdVMk/ZKQWQ=";
 }
