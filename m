From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phylophlan: 3.1.1 -> 3.2.1
Date: Sun, 29 Mar 2026 19:27:48 +0000
Message-ID: <504016.r4027169973@nixpkgs.nixlore.dev>
In-Reply-To: <504016@nixpkgs.nixlore.dev>
References: <504016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504016#pullrequestreview-4027169973
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello, it does not build! See https://logs.ofborg.org/?key=nixos/nixpkgs.504016&attempt_id=648d4387-d9c1-4c79-8ab2-fce1aef6a4f7.

Ok I checked, it looks like the `mafft` packaged is broken, it does not build.
