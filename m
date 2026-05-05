From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [measurement] disable nix in nixos tests
Date: Tue, 05 May 2026 05:31:53 +0000
Message-ID: <516645.c4376758085@nixpkgs.nixlore.dev>
In-Reply-To: <516645@nixpkgs.nixlore.dev>
References: <516645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516645#issuecomment-4376758085
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was me. I cancelled the second build eval. The first eval is just the baseline. So it won't have any impact as it is just redundant builds with current unstable. We can restart the second eval at a different time.
