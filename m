From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.18.7 -> 0.20.0
Date: Fri, 11 Sep 2026 14:33:28 +0000
Message-ID: <561555.rc3990193192@nixpkgs.nixlore.dev>
In-Reply-To: <561555.rc3989990282@nixpkgs.nixlore.dev>
References: <561555@nixpkgs.nixlore.dev> <561555.rc3989990282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561555#discussion_r3990193192
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix

Thank you very much! Actually, with `no_ui` set, all tests are passing (at least on x86), so I removed all tests from `skippedtests`.
What do you think about that?
