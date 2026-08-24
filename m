From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] R updates
Date: Mon, 24 Aug 2026 02:16:31 +0000
Message-ID: <552051.rc3840296990@nixpkgs.nixlore.dev>
In-Reply-To: <552051.rc3827345541@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev> <552051.rc3827345541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051#discussion_r3840296990
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix

I tried building on `aarch64-darwin` with `nixpkgs-review-gha` with sandbox enabled and it did not fail. Huh...
https://github.com/TomaSajt/nixpkgs-review-gha/actions/runs/32681921723/job/97299968813
