From: "Alexander Ben Nasrallah" <me@abn.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: CRAN and BioC update
Date: Fri, 24 Oct 2025 07:47:51 +0000
Message-ID: <455157.patch.6a770970c229@nixpkgs.nixlore.dev>
In-Reply-To: <455157@nixpkgs.nixlore.dev>
References: <455157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455157/commits/6a770970c229fdb9c7246f543fd288357752b0ff
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-experiment-packages.json   |    14 +-
 pkgs/development/r-modules/bioc-packages.json |   444 +-
 pkgs/development/r-modules/cran-packages.json | 17115 +++++++++-------
 3 files changed, 10273 insertions(+), 7300 deletions(-)

[nixlore: this patch is 1566435 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/6a770970c229fdb9c7246f543fd288357752b0ff.patch
