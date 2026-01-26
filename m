From: "offsetcyan" <offsetcyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-language-platform: 2025-07-21 -> 2026-01-15
Date: Mon, 26 Jan 2026 04:54:08 +0000
Message-ID: <483462.c3797896642@nixpkgs.nixlore.dev>
In-Reply-To: <483462@nixpkgs.nixlore.dev>
References: <483462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483462#issuecomment-3797896642
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Is there a bug in the update script? I thought with an update script they should be performed by @r-ryantm automatically.~ After running `nix-shell maintainers/scripts/update.nix --argstr package erlang-language-platform` and getting an error, yes there is a bug with the update script. I will take a look if nobody else beats me to it. Thank you for contributing this PR.
