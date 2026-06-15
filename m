From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-unwrapped: migrate from fastfetch.minimal
Date: Mon, 15 Jun 2026 17:19:19 +0000
Message-ID: <531869.r4499427995@nixpkgs.nixlore.dev>
In-Reply-To: <531869@nixpkgs.nixlore.dev>
References: <531869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531869#pullrequestreview-4499427995
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fastfetch --list-features` seems to give the same output for `fastfetch` and `fastfetch-unwrapped` now (which makes sense), but is there a way to find out which libraries fastfetch actually found and uses now?
