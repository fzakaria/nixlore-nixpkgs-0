From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlcxx: fix build
Date: Fri, 13 Nov 2026 10:53:38 +0000
Message-ID: <587152.rc4562409192@nixpkgs.nixlore.dev>
In-Reply-To: <587152.patch.e2a182469b19@nixpkgs.nixlore.dev>
References: <587152@nixpkgs.nixlore.dev> <587152.patch.e2a182469b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587152#discussion_r4562409192
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htmlcxx/package.nix b/pkgs/by-name/ht/htmlcxx/package.nix

This line does exactly the same as what you patch does, but now conflicts with it.
