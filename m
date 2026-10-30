From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] romm: fix import error
Date: Fri, 30 Oct 2026 19:41:59 +0000
Message-ID: <580640.c6531987359@nixpkgs.nixlore.dev>
In-Reply-To: <580640@nixpkgs.nixlore.dev>
References: <580640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580640#issuecomment-6531987359
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmmm, how come we didn't catch this on review? I guess it's because we build out a python env rather than doing a normal python build and test.

I guess the nixos test would have caught it if we ran it?
