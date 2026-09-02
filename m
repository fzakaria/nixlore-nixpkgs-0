From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] beam28Packages.erlang: 28.5.0.5 -> 28.5.0.6
Date: Wed, 02 Sep 2026 00:46:58 +0000
Message-ID: <558957.patch.85ee90689cb8@nixpkgs.nixlore.dev>
In-Reply-To: <558957@nixpkgs.nixlore.dev>
References: <558957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558957/commits/85ee90689cb852a7017c99c3293c85ef278d7128
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-28.5.0.6
(cherry picked from commit 24b19c0ca557568570c56295f355e94f6bdfd2a0)
---
 pkgs/development/interpreters/erlang/28.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/28.nix b/pkgs/development/interpreters/erlang/28.nix
index 307d26697211..3722a12eb1a9 100644
--- a/pkgs/development/interpreters/erlang/28.nix
+++ b/pkgs/development/interpreters/erlang/28.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "28.5.0.5";
-  hash = "sha256-dlAQcVdKYNsxY7XHMPgr25/X/1hEQP/jXUnj4IgvHIc=";
+  version = "28.5.0.6";
+  hash = "sha256-RjP7SmW6vH/sIf3w0ZROoQBbCTmsdGcqsm9rYU2Tfmw=";
 }
