From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxmf-rs: don't build and install xtask
Date: Tue, 25 Aug 2026 21:15:47 +0000
Message-ID: <556495.c5416902923@nixpkgs.nixlore.dev>
In-Reply-To: <556495@nixpkgs.nixlore.dev>
References: <556495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556495#issuecomment-5416902923
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this be reported upstream instead ?

This is not an upstream issue, we just build all cargo workspace members by default, xtask is just a workspace member.
