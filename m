From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icey: init at 2.5.1
Date: Thu, 08 Oct 2026 11:32:11 +0000
Message-ID: <504863.rc4218363478@nixpkgs.nixlore.dev>
In-Reply-To: <504863.patch.5b31cb190b60@nixpkgs.nixlore.dev>
References: <504863@nixpkgs.nixlore.dev> <504863.patch.5b31cb190b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504863#discussion_r4218363478
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icey/package.nix b/pkgs/by-name/ic/icey/package.nix

this in not a good way of doing this, multiple-output check out [multiple-output](https://nixos.org/manual/nixpkgs/stable/#chap-multiple-output) :)
