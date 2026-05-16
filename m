From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devin-cli: init at 2026.5.6-8
Date: Sat, 16 May 2026 23:49:38 +0000
Message-ID: <521115.c4468560252@nixpkgs.nixlore.dev>
In-Reply-To: <521115@nixpkgs.nixlore.dev>
References: <521115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521115#issuecomment-4468560252
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the updateScript by setting the version to 2026.5.6-7 and then running `nix-shell maintainers/scripts/update.nix --argstr package devin-cli` and it worked.
