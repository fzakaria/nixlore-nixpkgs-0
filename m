From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] procps: use `systemdLibs`, minor cleanup
Date: Wed, 10 Sep 2025 17:24:05 +0000
Message-ID: <439832.r3207136558@nixpkgs.nixlore.dev>
In-Reply-To: <439832@nixpkgs.nixlore.dev>
References: <439832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439832#pullrequestreview-3207136558
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! Sadly this isn't zero-rebuild, but if procps itself rebuilds fine I'd assume the rest does too.

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
