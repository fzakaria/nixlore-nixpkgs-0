From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-bin-unwrapped: adopt, bump
Date: Wed, 31 Dec 2025 22:02:15 +0000
Message-ID: <475582.r3621472536@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582#pullrequestreview-3621472536
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting mweinelt from the [waterfox](https://github.com/NixOS/nixpkgs/pull/388679) pr:

> Per our current packaging rules the maintainer list for browsers requires a committer to take care of unblocking security updates in a reasonable timeframe. This is something the community at large cannot guarantee.
> > Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.
>
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

This requirement need to be met, because they are a very critical component of a graphical system, security-wise.
