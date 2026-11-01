From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden-cli: manually prune deps
Date: Sun, 01 Nov 2026 21:12:45 +0000
Message-ID: <581914.c6563959322@nixpkgs.nixlore.dev>
In-Reply-To: <581914@nixpkgs.nixlore.dev>
References: <581914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581914#issuecomment-6563959322
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also unpins the nodejs version
> 
> Can we do that in a separate commit?

Done

~~Edit: Please wait to merge, I have a few more size optimizations I want to try before merging this.~~ Saved just over 50mb additionally by deleting sourcemaps.
