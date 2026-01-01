From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixVersions.nix_2_28: unbreak builds"
Date: Thu, 01 Jan 2026 20:28:25 +0000
Message-ID: <476006.c3704080693@nixpkgs.nixlore.dev>
In-Reply-To: <476006@nixpkgs.nixlore.dev>
References: <476006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476006#issuecomment-3704080693
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`export HOME=$(mktemp -d)` didn't seem to work I think, but this might be a testing issue on my side.
