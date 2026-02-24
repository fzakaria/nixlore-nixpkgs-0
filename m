From: "yash-garg" <yash-garg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 26.2.0 -> 26.2.1
Date: Tue, 24 Feb 2026 16:14:58 +0000
Message-ID: <493698.rc2848156464@nixpkgs.nixlore.dev>
In-Reply-To: <493698.rc2848154048@nixpkgs.nixlore.dev>
References: <493698@nixpkgs.nixlore.dev> <493698.rc2848154048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493698#discussion_r2848156464
X-GitHub-Login: yash-garg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix

you might also need to update `missing-hashes.json` otherwise the build might fail
