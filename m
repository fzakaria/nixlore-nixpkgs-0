From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 6.1.1 -> 6.2
Date: Sat, 18 Jul 2026 12:25:19 +0000
Message-ID: <530457.c5011239756@nixpkgs.nixlore.dev>
In-Reply-To: <530457@nixpkgs.nixlore.dev>
References: <530457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530457#issuecomment-5011239756
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I expect that this is what broke the `sfcgal` build:
https://hydra.nixos.org/build/338351740/nixlog/1/tail
