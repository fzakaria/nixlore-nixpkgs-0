From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.62.1 -> 1.63.0
Date: Tue, 15 Sep 2026 18:49:17 +0000
Message-ID: <563645.c5686182565@nixpkgs.nixlore.dev>
In-Reply-To: <563645@nixpkgs.nixlore.dev>
References: <563645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563645#issuecomment-5686182565
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran `nix-update -u playwright --commit` which runs the updateScript.

I don't know how exactly that command works, but I guess it commits only target package dir that's why playwright-python and playwright-mcp updates are missing
