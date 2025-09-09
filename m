From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team/bazel: add boltzmannrain
Date: Tue, 09 Sep 2025 18:37:22 +0000
Message-ID: <441549.patch.c61952c5417a@nixpkgs.nixlore.dev>
In-Reply-To: <441549@nixpkgs.nixlore.dev>
References: <441549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441549/commits/c61952c5417a73db7b57ba547e5a9f74fc1bfd6d
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the suggestion from `bazel_8` PR
https://github.com/NixOS/nixpkgs/pull/400941#pullrequestreview-3177427690
adding myself to Bazel maintainers team
---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 214e15b709af..9c9a7a9e121d 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -86,6 +86,7 @@ with lib.maintainers;
       groodt
       aherrmann
       ylecornec
+      boltzmannrain
     ];
     scope = "Bazel build tool & related tools https://bazel.build/";
     shortName = "Bazel";
