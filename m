From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coloquinte: 0.3.1 -> 0.4.3
Date: Thu, 08 Jan 2026 10:37:29 +0000
Message-ID: <477801.c3723250755@nixpkgs.nixlore.dev>
In-Reply-To: <477801@nixpkgs.nixlore.dev>
References: <477801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477801#issuecomment-3723250755
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lemon-graph is needed for openroad, which is needed for Librelane which I am trying to package for Nix.

I've opened a [fix for openroad](https://github.com/NixOS/nixpkgs/pull/478024) to unbreak the build until it's updated.

> NixOS/nixpkgs-committers This is one of seven PRs for Librelane.

You probably know this by know, but I just want to add my voice to [this comment](https://github.com/NixOS/nixpkgs/pull/471711#issuecomment-3722880762) and kindly ask you to refrain from pinging all committers in the future.
