From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] .github/labeler.yml: add libcosmicAppHook in COSMIC topic
Date: Mon, 08 Sep 2025 22:06:07 +0000
Message-ID: <441317.patch.f63781372872@nixpkgs.nixlore.dev>
In-Reply-To: <441317@nixpkgs.nixlore.dev>
References: <441317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441317/commits/f637813728724c4bcb58c0e5d0558abb2c6422aa
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index d4f43e31b084..c45842c6ac17 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -58,6 +58,7 @@
               - nixos/modules/services/display-managers/cosmic-greeter.nix
               - nixos/tests/cosmic.nix
               - pkgs/by-name/co/cosmic-*/**/*
+              - pkgs/by-name/li/libcosmicAppHook/*
               - pkgs/by-name/xd/xdg-desktop-portal-cosmic/*
 
 "6.topic: crystal":
