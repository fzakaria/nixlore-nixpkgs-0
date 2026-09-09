From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gotenberg has a ReDoS via extraHttpHeaders scope feature
Date: Wed, 09 Sep 2026 00:26:20 +0000
Message-ID: <507903.c5593853905@nixpkgs.nixlore.dev>
In-Reply-To: <507903@nixpkgs.nixlore.dev>
References: <507903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507903#issuecomment-5593853905
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `gotenberg` 8.30.0 and the latest bumps are to 8.36.0 by 4aae1f63343e on master and 8.34.0 by 9fa65ff4c1dd on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
