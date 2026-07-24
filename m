From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.15.22 -> 0.16.0
Date: Fri, 24 Jul 2026 18:03:08 +0000
Message-ID: <545026.c5072948060@nixpkgs.nixlore.dev>
In-Reply-To: <545026@nixpkgs.nixlore.dev>
References: <545026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545026#issuecomment-5072948060
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think you should be targeting the master branch for updates like this. It looks like your previous PR (#542643) went to `staging-nixos` as well, but [CONTRIBUTING.md suggests `master`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions). I'm saying this (not because I know for sure), because it could be related to the treefmt issue you're seeing here
> 
> I think it should target staging because of the many rebuilds caused by this change.

I'd say it's all right.
