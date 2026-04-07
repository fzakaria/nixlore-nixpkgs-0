From: "favonia" <favonia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cloudflare-ddns: package new options and update assertions
Date: Tue, 07 Apr 2026 18:14:45 +0000
Message-ID: <505505.c4201243352@nixpkgs.nixlore.dev>
In-Reply-To: <505505@nixpkgs.nixlore.dev>
References: <505505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505#issuecomment-4201243352
X-GitHub-Login: favonia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shokerplz Thanks for the comment:
1. About the more structured `logging.emoji` and `logging.quiet`: I am fine with either structure. Any other thoughts before I change the PR again? @MiniHarinn 
2. The file version is tracked by https://github.com/favonia/cloudflare-ddns/issues/1024. Unfortunately, you will have to wait until 1.17.0 to have that. It was my oversight not to include the file version, and the implementation was delayed by my illness further.
