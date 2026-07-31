From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stac-validator: fix pyproject name
Date: Fri, 31 Jul 2026 08:19:49 +0000
Message-ID: <547349.c5140838295@nixpkgs.nixlore.dev>
In-Reply-To: <547349@nixpkgs.nixlore.dev>
References: <547349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547349#issuecomment-5140838295
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like upstream changed the pyproject name from `stac_validator` to `stac_valid` [recently](https://github.com/StacLabs/stac-validator/commit/75c867e550c5589cc84d2d6f690130b93ba97d58). Looking at the commit message, I am not really sure if this change was intentional.
