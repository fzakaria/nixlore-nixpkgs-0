From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.svgdigitizer: relax pillow dependency
Date: Tue, 17 Nov 2026 08:52:42 +0000
Message-ID: <588709.c6943327088@nixpkgs.nixlore.dev>
In-Reply-To: <588709@nixpkgs.nixlore.dev>
References: <588709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588709#issuecomment-6943327088
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed it per [upstream's response](https://github.com/echemdb/svgdigitizer/pull/331). Note that the PR title and the commit title should have always been prefixed with `python3Packages.svgdigitizer` and not simply `svgdigitizer`, since the former is the actual attribute name affected.
