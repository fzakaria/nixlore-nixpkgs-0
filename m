From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.countryguess: 0.4.7 -> 0.4.8
Date: Mon, 08 Dec 2025 22:42:28 +0000
Message-ID: <456382.c3629327484@nixpkgs.nixlore.dev>
In-Reply-To: <456382@nixpkgs.nixlore.dev>
References: <456382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456382#issuecomment-3629327484
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are indeed being run, the package is listed in the PR's description has it noted as being broken by the update (due to the tests).

EDIT: ah, weirdly it isn't listed as broken in _your_ `nixpkgs-review` comment, not sure why.

EDIT2: building it on ToT works, not sure _why_ the initial description reported a break then. Dismiss my previous comment.
