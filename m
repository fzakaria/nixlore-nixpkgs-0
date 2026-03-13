From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erlang_26: 26.2.5.17 -> 26.2.5.18
Date: Fri, 13 Mar 2026 21:41:49 +0000
Message-ID: <499684.patch.acc8ec02e32a@nixpkgs.nixlore.dev>
In-Reply-To: <499684@nixpkgs.nixlore.dev>
References: <499684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499684/commits/acc8ec02e32a30757a97d0a6d7f5b9d58669f544
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-26.2.5.18
(cherry picked from commit 70539d09373a9c23877823a05d4daf680caf6b4f)
---
 pkgs/development/interpreters/erlang/26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/26.nix b/pkgs/development/interpreters/erlang/26.nix
index 4d5c30435326..c3de12390853 100644
--- a/pkgs/development/interpreters/erlang/26.nix
+++ b/pkgs/development/interpreters/erlang/26.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "26.2.5.17";
-  hash = "sha256-UUAC7SCWQlDC869IlJooeCPvIpro4DKnmTk3JxbyJOA=";
+  version = "26.2.5.18";
+  hash = "sha256-mCkJeRf6PsMsVJXBIpPoHMff5JyVXLSzPzCyLiJtgJo=";
 }
