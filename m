From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] rPackages: CRAN and BioC update
Date: Thu, 19 Feb 2026 22:53:47 +0000
Message-ID: <492288.patch.9deca009e6dd@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/9deca009e6dd5a431374f0b9cca26762b0064572
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.json   |    27 +-
 .../r-modules/bioc-experiment-packages.json   |  1478 +-
 pkgs/development/r-modules/bioc-packages.json |  1218 +-
 pkgs/development/r-modules/cran-packages.json | 26992 +++++++++-------
 4 files changed, 17422 insertions(+), 12293 deletions(-)

[nixlore: this patch is 2473771 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.json b/pkgs/development/r-modules/bioc-annotation-packages.json
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/9deca009e6dd5a431374f0b9cca26762b0064572.patch
