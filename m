From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: 1.08.20121209 -> 109.6, add maintainer
Date: Sun, 05 Oct 2025 22:01:47 +0000
Message-ID: <448928.c3369361751@nixpkgs.nixlore.dev>
In-Reply-To: <448928@nixpkgs.nixlore.dev>
References: <448928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448928#issuecomment-3369361751
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The game is building and running fine on `x86_64-linux`, `x86_64-darwin` and `aarch64-darwin` now. 
aarch64-linux is failing in the nixpkgs-review-gha, I'm still not sure how to fix it. 

I don't have a machine to test so it is time to get creative... 

Edit: Okay, it seems to be building okay for aarch64-linux, it built without errors in my remote machine.
