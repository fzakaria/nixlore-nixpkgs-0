From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.13.1 -> 0.14.0
Date: Thu, 09 Oct 2025 16:54:17 +0000
Message-ID: <450098.r3319837962@nixpkgs.nixlore.dev>
In-Reply-To: <450098@nixpkgs.nixlore.dev>
References: <450098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450098#pullrequestreview-3319837962
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw this can go to `staging-nixos` these days (applies to everything with `10.rebuild-nixos-tests`).

Everything in there will usually be merged with the next kernel update, i.e. ~weekly.

See also https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-rebuilding-all-nixos-tests
