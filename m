From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: use pnpm fetcherVersion 5
Date: Thu, 12 Nov 2026 12:59:59 +0000
Message-ID: <587154.c6824291559@nixpkgs.nixlore.dev>
In-Reply-To: <587154@nixpkgs.nixlore.dev>
References: <587154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587154#issuecomment-6824291559
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot successfully rebuild this package from nixpkgs `b040575ebc7f670a22754efad2e454cae547d52e` that supposedly built on hydra: https://hydra.nixos.org/build/353072511
It fails with the `sed` error in `tsx`. 

Darwin really works in mysterious ways...

I'm tempted to just let this be merged and maybe it'll work on hydra for all I know :shrug: 

Suggestions appreciated
