From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: don't abort builds when g-ir-scanner is absent
Date: Mon, 07 Sep 2026 13:11:30 +0000
Message-ID: <557920.c5571144336@nixpkgs.nixlore.dev>
In-Reply-To: <557920@nixpkgs.nixlore.dev>
References: <557920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557920#issuecomment-5571144336
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there's a simpler one-line fix:
> 
> https://github.com/NixOS/nixpkgs/blob/58973d74f1893afe13f5902919803a0e99da0ca4/pkgs/build-support/cc-wrapper/setup-hook.sh#L57-L61

Thanks @wegank. That is indeed cleaner
