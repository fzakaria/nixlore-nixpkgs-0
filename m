From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea: After=mysql.service but mysql isn't installed and used locally
Date: Fri, 20 Feb 2026 10:02:28 +0000
Message-ID: <446408.c3932795525@nixpkgs.nixlore.dev>
In-Reply-To: <446408@nixpkgs.nixlore.dev>
References: <446408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446408#issuecomment-3932795525
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgejo already fixed this: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/misc/forgejo.nix#L676
