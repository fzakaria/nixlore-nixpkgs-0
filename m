From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] forgejo-runner: tebriel added to maintainers
Date: Tue, 02 Sep 2025 23:09:33 +0000
Message-ID: <439739.patch.14061fbecc66@nixpkgs.nixlore.dev>
In-Reply-To: <439739@nixpkgs.nixlore.dev>
References: <439739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439739/commits/14061fbecc66b1656088dae8c8a5ff60f72ef707
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo-runner/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index c270c24fe6c4..499c58eaf8e5 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -99,6 +99,7 @@ buildGoModule rec {
       adamcstephens
       emilylange
       christoph-heiss
+      tebriel
     ];
     mainProgram = "forgejo-runner";
   };
