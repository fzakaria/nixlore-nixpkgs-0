From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: bump to nodejs_22
Date: Mon, 01 Dec 2025 11:15:07 +0000
Message-ID: <466607.c3595968482@nixpkgs.nixlore.dev>
In-Reply-To: <466607@nixpkgs.nixlore.dev>
References: <466607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466607#issuecomment-3595968482
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/466605 is the issue and for me at least nodejs_22 was built by hydra, while nodejs_20 was not.  I guess a proper fix would be to fix build of nodejs_20 instead…
