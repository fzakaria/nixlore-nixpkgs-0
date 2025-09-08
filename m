From: "TomRomeo" <tom.romeo.doil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: update wrongly formatted alert in nixpkgs README.md
Date: Mon, 08 Sep 2025 17:57:21 +0000
Message-ID: <441267.patch.ca66a204a1d8@nixpkgs.nixlore.dev>
In-Reply-To: <441267@nixpkgs.nixlore.dev>
References: <441267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441267/commits/ca66a204a1d839cff98a90a8f48430cbe6018097
X-GitHub-Login: TomRomeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 694de2858e43..c5adb39ba146 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -205,8 +205,8 @@ Other than that, PR titles have meaning only for humans.
 It is recommended to keep the PR title in sync with the commit title, to make it easier to find.
 For PRs with multiple commits, the PR title should be a general summary of these commits.
 
-[!NOTE]
-Marking a PR as a draft does not prevent automatic builds.
+> [!NOTE]
+> Marking a PR as a draft does not prevent automatic builds.
 
 ## Category Hierarchy
 [categories]: #category-hierarchy
