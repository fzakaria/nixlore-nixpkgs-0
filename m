From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] beam27Packages.erlang: 27.3.4.20 -> 27.3.4.21
Date: Wed, 09 Dec 2026 21:53:37 +0000
Message-ID: <600039.patch.7aa4beee9418@nixpkgs.nixlore.dev>
In-Reply-To: <600039@nixpkgs.nixlore.dev>
References: <600039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600039/commits/7aa4beee94182b6b8489a034d5a773fcaf8efe40
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erlang/otp/compare/OTP-27.3.4.20...OTP-27.3.4.21

Changelog: https://github.com/erlang/otp/releases/tag/OTP-27.3.4.21
(cherry picked from commit ce29bdb5f8e91c9d41384819dcc67b742e1b22b6)
---
 pkgs/development/interpreters/erlang/27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index ae8f1cde20b7..03ca99cf5662 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "27.3.4.20";
-  hash = "sha256-HPuiLm2mH+KlWOvtLufcn81sxEqNqc2XZ1fhazf98mA=";
+  version = "27.3.4.21";
+  hash = "sha256-7OspnJ7vUVw/OpfAjRuRmHzsIzlwGOIVMcfKxqBCw6s=";
 }
