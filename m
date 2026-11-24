From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] beam28Packages.erlang: 28.5.0.8 -> 28.5.0.9
Date: Tue, 24 Nov 2026 20:22:47 +0000
Message-ID: <592695.patch.2f2d044ff39f@nixpkgs.nixlore.dev>
In-Reply-To: <592695@nixpkgs.nixlore.dev>
References: <592695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592695/commits/2f2d044ff39fce066edaabc5585a3946381e116b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-28.5.0.9
(cherry picked from commit 8c1ef54fe5f7eeedc3103786e879437ce7f60caf)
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
