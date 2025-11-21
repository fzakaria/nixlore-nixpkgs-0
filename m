From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: fix build, 0.10.3 -> 0.10.5
Date: Fri, 21 Nov 2025 15:58:46 +0000
Message-ID: <463705.c3563652692@nixpkgs.nixlore.dev>
In-Reply-To: <463705@nixpkgs.nixlore.dev>
References: <463705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463705#issuecomment-3563652692
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested on `x86_64-linux`, most features like log-in, creating and starting a modpack work. Downloading mods and other content doesn't (because of the mentioned missing env vars). Java fails to download and isn't picked up by default. :)

Thanks, that's very helpful! That sounds better than it being broken.

In the future I plan to maintain this (and use it regularly, I'm still on Prism) :)
