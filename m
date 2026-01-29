From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wildergarden-maim: init at 0-unstable-2025-12-17
Date: Thu, 29 Jan 2026 06:37:31 +0000
Message-ID: <461467.rc2740177847@nixpkgs.nixlore.dev>
In-Reply-To: <461467.patch.ea14011c4371@nixpkgs.nixlore.dev>
References: <461467@nixpkgs.nixlore.dev> <461467.patch.ea14011c4371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461467#discussion_r2740177847
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wildergarden-maim/package.nix b/pkgs/by-name/wi/wildergarden-maim/package.nix

This can become fat lto, like here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/qd/qdelay/package.nix#L65-L73
