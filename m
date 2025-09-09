From: "nebulorum" <nebulorum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimplugin-luajit2.1-grug-far.nvim
Date: Tue, 09 Sep 2025 21:20:06 +0000
Message-ID: <434296.c3272305184@nixpkgs.nixlore.dev>
In-Reply-To: <434296@nixpkgs.nixlore.dev>
References: <434296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434296#issuecomment-3272305184
X-GitHub-Login: nebulorum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any action do get this built on 25.05 stable? The build is failing consistently. I rolled back to the last version that worked on [Hydra](https://hydra.nixos.org/build/304318872) and I could build my system with version 1.6.11. I tried to look at what change, but I'm not sure I understand how Hydra works. My impression is that the build is breaking for some other reason.
