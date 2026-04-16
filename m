From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uv: add miniharinn to maintainers
Date: Thu, 16 Apr 2026 15:19:33 +0000
Message-ID: <510621.patch.3ebe3bd0f88d@nixpkgs.nixlore.dev>
In-Reply-To: <510621@nixpkgs.nixlore.dev>
References: <510621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510621/commits/3ebe3bd0f88d3bb499eab6717a1ea9f9e65d2260
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 189dd7d38ac5..c328f2b5d2a4 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -86,6 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       bengsparks
       GaetanLepage
       prince213
+      miniharinn
     ];
     mainProgram = "uv";
 
