From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spire: 1.13.1 -> 1.13.2
Date: Wed, 22 Oct 2025 15:18:59 +0000
Message-ID: <454565.c3432973257@nixpkgs.nixlore.dev>
In-Reply-To: <454565@nixpkgs.nixlore.dev>
References: <454565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454565#issuecomment-3432973257
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR for spire includes changes that I assume work around the regression. 1.13.1 is failing tests in nixpkgs on master and nixos-unstable-small but 1.13.2 works, I'm already running it on a bunch of machines.
