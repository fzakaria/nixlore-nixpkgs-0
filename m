From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evolution: Backup failed because of tar dependancy
Date: Thu, 27 Nov 2025 15:19:03 +0000
Message-ID: <465392.c3586413362@nixpkgs.nixlore.dev>
In-Reply-To: <465392@nixpkgs.nixlore.dev>
References: <465392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465392#issuecomment-3586413362
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@1RandHomme can you test and approve it? (Although it is correct so a test isn't really needed)

You can use https://github.com/Mic92/nixpkgs-review?tab=readme-ov-file#usage or
https://wiki.nixos.org/wiki/Nixpkgs/Reviewing_changes to make it permanent for now

But I see you're on 25.05 and I don't know if there's issues with running a newer version of evolution and then going back, you seem to have a backup already so that probably doesn't matter to you. 
You can use the second method to make permanent and stay on the new version
Evolution 3.56 vs 3.58
