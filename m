From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wf-config
Date: Thu, 04 Jun 2026 17:57:26 +0000
Message-ID: <527875.c4624801791@nixpkgs.nixlore.dev>
In-Reply-To: <527875@nixpkgs.nixlore.dev>
References: <527875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527875#issuecomment-4624801791
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah there's a lot of packages that depend on doctest, so it landed in staging.
But should hopefully land in `nixos-unstable` and `nixos-26.05` in a couple days.
