From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang_26: 26.2.5.19 -> 26.2.5.20
Date: Tue, 21 Apr 2026 21:58:00 +0000
Message-ID: <512206.patch.36894b4f7fb4@nixpkgs.nixlore.dev>
In-Reply-To: <512206@nixpkgs.nixlore.dev>
References: <512206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512206/commits/36894b4f7fb475b94e5b71ab0cc4018574ff3f8c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-26.2.5.20
---
 pkgs/development/interpreters/erlang/26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/26.nix b/pkgs/development/interpreters/erlang/26.nix
index 223f7a23de52..5bf415296293 100644
--- a/pkgs/development/interpreters/erlang/26.nix
+++ b/pkgs/development/interpreters/erlang/26.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "26.2.5.19";
-  hash = "sha256-n9YQXuPmNtGin/+Sa9PBRfP9sNP6YfefCswzvEhYOlQ=";
+  version = "26.2.5.20";
+  hash = "sha256-DEmqigZEMlqqQf71JLSjC0wmWYXprCyt6HOBvH8K/zw=";
 }
