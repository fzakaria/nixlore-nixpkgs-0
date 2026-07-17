From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_In_GDAL_3.1.0_through_3.13.0,_scanForGeometryContainers_in_?= =?utf-8?q?the_netCDF_driver_=E2=80=A6?=
Date: Fri, 17 Jul 2026 14:36:16 +0000
Message-ID: <525297.c5004369084@nixpkgs.nixlore.dev>
In-Reply-To: <525297@nixpkgs.nixlore.dev>
References: <525297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525297#issuecomment-5004369084
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/geospatial 3.13.1 was landed on unstable but from what I can see 26.05 is still at 3.12.4 and was not patched for this issue. Is it fine to backport the upgrade to 3.13.1 or do we need to patch the 3.12.4 version we have in 26.05?
