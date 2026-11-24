From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] beam28Packages.erlang: 28.5.0.8 -> 28.5.0.9
Date: Tue, 24 Nov 2026 17:51:14 +0000
Message-ID: <592657.patch.8c1ef54fe5f7@nixpkgs.nixlore.dev>
In-Reply-To: <592657@nixpkgs.nixlore.dev>
References: <592657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592657/commits/8c1ef54fe5f7eeedc3103786e879437ce7f60caf
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-28.5.0.9
---
 pkgs/development/interpreters/erlang/28.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/28.nix b/pkgs/development/interpreters/erlang/28.nix
index ea24b84f5964..fe1ef2c6bb0f 100644
--- a/pkgs/development/interpreters/erlang/28.nix
+++ b/pkgs/development/interpreters/erlang/28.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "28.5.0.8";
-  hash = "sha256-HIqy0M/UfncF+Pdo+lG0Q66bc5ikZU04obcqQ1hlqhU=";
+  version = "28.5.0.9";
+  hash = "sha256-B1WaKO6qCSn/P+c8vShivC1LoRXV/AHGtlG7M7jwWIk=";
 }
