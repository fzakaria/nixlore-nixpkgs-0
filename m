From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux: only throw with aliases enabled
Date: Wed, 23 Jul 2025 07:02:20 +0000
Message-ID: <427243.c3106117939@nixpkgs.nixlore.dev>
In-Reply-To: <427243@nixpkgs.nixlore.dev>
References: <427243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427243#issuecomment-3106117939
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR:
- no rebuilds
- only changes for CI on non-x86_64-linux
- touches something that should eventually go away and become a variant anyway

I think the change should be non-controversial enough to just merge it.
