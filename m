From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: support --specialisation for build-vm{,with-bootloader}
Date: Wed, 02 Sep 2026 09:29:12 +0000
Message-ID: <558909.c5507441859@nixpkgs.nixlore.dev>
In-Reply-To: <558909@nixpkgs.nixlore.dev>
References: <558909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558909#issuecomment-5507441859
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I won't have time to work on this myself anytime soon

IMO, we shouldn't block this fix until we have `build-image` so we should review this and merge anyway, and someone else can work on adding support for `--specialisation` to `build-image` in the future.
