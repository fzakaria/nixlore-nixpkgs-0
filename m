From: "Tomuus" <Tomuus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluxer-bin: init at 0.0.8
Date: Wed, 18 Feb 2026 13:05:01 +0000
Message-ID: <490554.c3920730270@nixpkgs.nixlore.dev>
In-Reply-To: <490554@nixpkgs.nixlore.dev>
References: <490554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490554#issuecomment-3920730270
X-GitHub-Login: Tomuus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the issue isn't on my side but with the appimage itself as running it with appimage-run causes the same error :( . I'm leaving the downsteam pr open but it won't be merged as we can't purposely add broken packages to this repo, if the fix comes before this pr gets closed it might get merged into WoutFontaine's repo and then with this pr to official nixpkgs, as this probably wont happen I'll just open a new pr here whenever the aarch64-linux package gets fixed
