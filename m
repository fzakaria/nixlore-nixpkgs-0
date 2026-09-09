From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aardvark-dns has incorrect error handling for malformed tcp packets
Date: Wed, 09 Sep 2026 00:04:30 +0000
Message-ID: <507906.c5593656096@nixpkgs.nixlore.dev>
In-Reply-To: <507906@nixpkgs.nixlore.dev>
References: <507906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507906#issuecomment-5593656096
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `aardvark-dns` 1.17.1 and the latest bumps are to 2.1.0 by 839678550f75 on master and 1.17.1 by a74b290313a6 on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
