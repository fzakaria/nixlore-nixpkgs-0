From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.44.0 -> 3.44.1
Date: Tue, 29 Jul 2025 09:09:42 +0000
Message-ID: <427601.r3066407189@nixpkgs.nixlore.dev>
In-Reply-To: <427601@nixpkgs.nixlore.dev>
References: <427601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427601#pullrequestreview-3066407189
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff is good, `nix-build -A qgis.tests` is failing on CI due to timeout but is passing on my machine.

Reviewed-by: imincik <imincik@users.noreply.github.com>
