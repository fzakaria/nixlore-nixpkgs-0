From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: allow deploying closures
Date: Thu, 22 Jan 2026 17:08:11 +0000
Message-ID: <482430.c3785562376@nixpkgs.nixlore.dev>
In-Reply-To: <482430@nixpkgs.nixlore.dev>
References: <482430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482430#issuecomment-3785562376
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should've named this `--system|--closure` to be congruent with `nixos-install`.   As I have in this PR that has been open for 3 years (In draft ; so sorry about that) https://github.com/NixOS/nixpkgs/pull/220705

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nixos-install/nixos-install.sh#L39-L41
