From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjpeg: Fix CMake variables about CMake module install location and improve overridability with `finalAttrs`
Date: Sat, 04 Oct 2025 03:23:53 +0000
Message-ID: <428932.c3367834531@nixpkgs.nixlore.dev>
In-Reply-To: <428932@nixpkgs.nixlore.dev>
References: <428932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428932#issuecomment-3367834531
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openjpeg`'s direct reverse dependencies that uses CMake:
- ansel
- arcan
- blender
- darktable
- dcm2niix
- beamerpresenter
- eccodes
- gdal
- gdcm
- jfbview
- krita
- opencv4
- pdf4qt
- poppler
- python3Packages.pylibjpeg-openjpeg
- scantailor-universal
- xygrib
