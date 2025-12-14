From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add AcceptEnv as an option
Date: Sun, 14 Dec 2025 02:01:39 +0000
Message-ID: <461612.c3650055313@nixpkgs.nixlore.dev>
In-Reply-To: <461612@nixpkgs.nixlore.dev>
References: <461612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461612#issuecomment-3650055313
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests LGTM though, ran the whole suite locally. :+1: 

Would be good to drop something in https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/111 and add a breaking change to the 26.05 changelog under the backward incompatibilities section so it doesn't sneak up on people.
