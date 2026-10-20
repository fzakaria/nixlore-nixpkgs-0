From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] rPackages: update CRAN and BioC
Date: Tue, 20 Oct 2026 12:02:44 +0000
Message-ID: <576371.patch.c8a09ceb3da3@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/c8a09ceb3da3301f89132a713ca0fb40240083fe
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.json   |   928 +
 .../r-modules/bioc-experiment-packages.json   |   464 +-
 pkgs/development/r-modules/bioc-packages.json |  2924 +-
 pkgs/development/r-modules/cran-packages.json | 52760 +++++++++++++---
 4 files changed, 46777 insertions(+), 10299 deletions(-)

[nixlore: this patch is 8357081 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.json b/pkgs/development/r-modules/bioc-annotation-packages.json
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/c8a09ceb3da3301f89132a713ca0fb40240083fe.patch
