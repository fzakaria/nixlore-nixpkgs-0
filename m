From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scroll-reverser: fix "app is damaged" error on launch
Date: Thu, 13 Aug 2026 13:17:41 +0000
Message-ID: <551917.rc3775672736@nixpkgs.nixlore.dev>
In-Reply-To: <551917.rc3767938646@nixpkgs.nixlore.dev>
References: <551917@nixpkgs.nixlore.dev> <551917.rc3767938646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551917#discussion_r3775672736
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scroll-reverser/package.nix b/pkgs/by-name/sc/scroll-reverser/package.nix

@SuperSandro2000 would you mind giving this an approval or should I refactor to use unpackCmd?
I just wanted to keep the diff small.
