From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove remaining 'with [a-zA-Z]*lib;' from pkgs
Date: Sun, 21 Dec 2025 19:35:02 +0000
Message-ID: <473062.c3679322511@nixpkgs.nixlore.dev>
In-Reply-To: <473062@nixpkgs.nixlore.dev>
References: <473062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473062#issuecomment-3679322511
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther @philiptaron Another manual cleanup, now for all `with lib;`s under `pkgs`. (Remaining: `nixos/tests` and `nixos/modules`.)
