From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test driver: normalize callpackage call
Date: Sun, 07 Dec 2025 23:48:52 +0000
Message-ID: <468717.c3623807068@nixpkgs.nixlore.dev>
In-Reply-To: <468717@nixpkgs.nixlore.dev>
References: <468717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468717#issuecomment-3623807068
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not much of a python maintainer, but no special concerns from me as someone who has worked a bit `nixos/lib/testing`.

Something we probably should take into account is infra has set up a `staging-nixos` branch for these kinds of rebuilds. Could you target that branch?
