From: "JeffDess" <JeffDess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add update script
Date: Fri, 16 Jan 2026 01:05:44 +0000
Message-ID: <480375.c3757594513@nixpkgs.nixlore.dev>
In-Reply-To: <480375@nixpkgs.nixlore.dev>
References: <480375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480375#issuecomment-3757594513
X-GitHub-Login: JeffDess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not only can the abstration be removed, it can also be moved to `by-name`

@Pandapip1 You are suggesting to move `pkgs/tools/networking/openconnect/default.nix` -> `pkgs/by-name/op/openconnect/default.nix`?
