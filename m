From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding beets requires a `packageOverrides` argument to `python3.override` for `pyrate-limiter`
Date: Thu, 26 Feb 2026 18:08:09 +0000
Message-ID: <493689.c3968311825@nixpkgs.nixlore.dev>
In-Reply-To: <493689@nixpkgs.nixlore.dev>
References: <493689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493689#issuecomment-3968311825
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current `master` branch top-level attribute `beets` is also broken due to a different reason, so it'll take some time for it to work there, with or without https://github.com/NixOS/nixpkgs/pull/488256 .
