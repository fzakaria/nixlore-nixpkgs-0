From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: disable flake auto-detection when --file or --attr is used
Date: Wed, 03 Jun 2026 15:29:00 +0000
Message-ID: <527046.r4420084772@nixpkgs.nixlore.dev>
In-Reply-To: <527046@nixpkgs.nixlore.dev>
References: <527046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527046#pullrequestreview-4420084772
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI is failing because of the linter checks, please fix them and run `nix-build -A nixos-rebuild-ng.tests.linters`.
