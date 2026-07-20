From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_In_GDAL_3.1.0_through_3.13.0,_scanForGeometryContainers_in_?= =?utf-8?q?the_netCDF_driver_=E2=80=A6?=
Date: Mon, 20 Jul 2026 07:34:24 +0000
Message-ID: <525297.c5019829457@nixpkgs.nixlore.dev>
In-Reply-To: <525297@nixpkgs.nixlore.dev>
References: <525297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525297#issuecomment-5019829457
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Answer : "The only maintained branch currently is 3.13". So I'd vote for a backport of 3.13, but I guess we can also maintain that patch on top of 3.12 if it applies cleanly. WDYT [@imincik](https://github.com/imincik)?

I would prefer patch for 3.12. I recently added [few patches](https://github.com/NixOS/nixpkgs/pull/542526)
