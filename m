From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] evince: 48.1 -> 48.4
Date: Fri, 22 May 2026 15:10:20 +0000
Message-ID: <522872.c4519909578@nixpkgs.nixlore.dev>
In-Reply-To: <522872@nixpkgs.nixlore.dev>
References: <522872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522872#issuecomment-4519909578
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin build failure is https://github.com/NixOS/nixpkgs/pull/521595, maybe we should also backport that
hqplayer is the same as the original PR, missing `*.deb` file
