From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] .git-blame-ignore-revs: add nixf-diagnose commits
Date: Sun, 05 Oct 2025 11:03:34 +0000
Message-ID: <448813.patch.a5a98e5019bd@nixpkgs.nixlore.dev>
In-Reply-To: <448813@nixpkgs.nixlore.dev>
References: <448813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448813/commits/a5a98e5019bd24678918f7f459d8642c427068ef
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 95696dbd41c2..9c378d5f065f 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -273,3 +273,8 @@ a034fb50f79816c6738fb48b48503b09ea3b0132
 # nixfmt 1.0.0
 a46262ae77e4016fe5a4a390c4a39c0c1b266428 # !autorebase nix-shell --run treefmt
 aefcb0d50d1124314429a11ed6b7aaaedf2861c5 # !autorebase nix-shell --run treefmt
+
+# nixf-diagnose
+6c1e6f90d35932355fdee300b13136a8b7ec851c # !autorebase nix-shell --run treefmt
+1c6af9ba0a9667e10ad97f53d2cff663abc290c9 # !autorebase nix-shell --run treefmt
+5cbdb94f3aa2e7de13f3c0a67899ec17427b58ce # !autorebase nix-shell --run treefmt
