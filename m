From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: which English spelling should the manuals use?
Date: Wed, 21 Oct 2026 23:48:17 +0000
Message-ID: <577106.c6329127204@nixpkgs.nixlore.dev>
In-Reply-To: <577106@nixpkgs.nixlore.dev>
References: <577106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577106#issuecomment-6329127204
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My perception was that the nix repository kind-of already decided this for us. (https://github.com/NixOS/nix/pull/9017) I remember i wrote this into some comment but cant find it now. All manuals should ideally follow the same exact language. And since the nix-manual and the nix-commands already decided, the rest should ideally just follow that. 

Nix uses british english though I'm not familiar enough with the exact differences. Ideally this is enforce through a linter. 

cc @trespaul is currently playing with vale.
