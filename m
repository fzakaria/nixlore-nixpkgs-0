From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis-ltr: 3.40.8 -> 3.40.9
Date: Tue, 29 Jul 2025 09:32:13 +0000
Message-ID: <427584.r3066512099@nixpkgs.nixlore.dev>
In-Reply-To: <427584@nixpkgs.nixlore.dev>
References: <427584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427584#pullrequestreview-3066512099
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff is good, `nix-build -A qgis-ltr.tests` is failing on CI due to timeout but is passing on my machine.

Reviewed-by: imincik <imincik@users.noreply.github.com>
