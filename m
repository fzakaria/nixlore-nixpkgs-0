From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy: Unauthenticated SSRF via file_type query parameter injection in image endpoint
Date: Wed, 09 Sep 2026 00:19:37 +0000
Message-ID: <497576.c5593793464@nixpkgs.nixlore.dev>
In-Reply-To: <497576@nixpkgs.nixlore.dev>
References: <497576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497576#issuecomment-5593793464
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `lemmy-server` 0.19.16 which is in both nixos-unstable (0.19.20) and nixos-26.05 (0.19.19) now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
