From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: switch to binary wrapper
Date: Wed, 26 Nov 2025 02:18:40 +0000
Message-ID: <462400.c3578570119@nixpkgs.nixlore.dev>
In-Reply-To: <462400@nixpkgs.nixlore.dev>
References: <462400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462400#issuecomment-3578570119
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've confirmed that this PR also works on Linux rebased on top of the latest podman-desktop version: https://github.com/NixOS/nixpkgs/pull/463074 and that it will not result in git conflict with the PR (which is currently in merge queue).

I'll send the patch into merge queue too then.
