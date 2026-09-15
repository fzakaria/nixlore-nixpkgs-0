From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: only build tests that can work on current feature flags
Date: Tue, 15 Sep 2026 22:53:31 +0000
Message-ID: <541437.c5689169499@nixpkgs.nixlore.dev>
In-Reply-To: <541437@nixpkgs.nixlore.dev>
References: <541437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541437#issuecomment-5689169499
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541437 --additional-package gdal.tests --additional-package gdalMinimal.tests`
Commit: `f6fd1ae79f5b89a9b958cd76c5480a24425200fb`

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- gdal.tests.gdalinfo-format-geotiff
- gdal.tests.gdalinfo-version
- gdal.tests.ogrinfo-format-geopackage
- gdal.tests.ogrinfo-version
- gdal.tests.raster-file
- gdal.tests.vector-file
- gdalMinimal.tests.gdalinfo-format-geotiff
- gdalMinimal.tests.gdalinfo-version
- gdalMinimal.tests.ogrinfo-format-geopackage
- gdalMinimal.tests.ogrinfo-version
- gdalMinimal.tests.raster-file
- gdalMinimal.tests.vector-file
