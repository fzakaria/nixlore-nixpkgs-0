From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geos: 3.13.1 -> 3.14.0
Date: Sat, 23 Aug 2025 09:34:48 +0000
Message-ID: <435608.c3216605063@nixpkgs.nixlore.dev>
In-Reply-To: <435608@nixpkgs.nixlore.dev>
References: <435608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435608#issuecomment-3216605063
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* postgresqlPackages.postgis is failing
* python3Packages.shapely is failing (18 tests failed) - fixed with https://github.com/NixOS/nixpkgs/pull/435608/commits/0b5ecf294ce560dc6d6b73ea42e47b655431566a
