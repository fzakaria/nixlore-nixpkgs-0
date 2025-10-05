From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vision-cursor: init at 1.0
Date: Sun, 05 Oct 2025 00:35:08 +0000
Message-ID: <440541.c3368633308@nixpkgs.nixlore.dev>
In-Reply-To: <440541@nixpkgs.nixlore.dev>
References: <440541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440541#issuecomment-3368633308
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `package.nix` looks great, but with 0 stars and no apparent users I feel like this is way too niche to be included in nixpkgs... I am closing this for now, but feel free to reopen if you don't agree.

This is probably better handled by a `flake.nix`/`default.nix` in your repo, you should even be able to reuse most of the code you wrote for this PR.
