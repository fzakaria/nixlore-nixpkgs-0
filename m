From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wildergarden-maim: init at 0-unstable-2025-12-17
Date: Fri, 30 Jan 2026 09:23:58 +0000
Message-ID: <461467.rc2745371421@nixpkgs.nixlore.dev>
In-Reply-To: <461467.patch.ea14011c4371@nixpkgs.nixlore.dev>
References: <461467@nixpkgs.nixlore.dev> <461467.patch.ea14011c4371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461467#discussion_r2745371421
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wildergarden-maim/package.nix b/pkgs/by-name/wi/wildergarden-maim/package.nix

isLinux is always true, now that you've removed darwin from this PR.
