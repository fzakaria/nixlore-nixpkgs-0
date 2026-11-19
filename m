From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: Eval using the current stdenv, not another one
Date: Thu, 19 Nov 2026 03:05:07 +0000
Message-ID: <590079.c6998416701@nixpkgs.nixlore.dev>
In-Reply-To: <590079@nixpkgs.nixlore.dev>
References: <590079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590079#issuecomment-6998416701
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then use `pkgsStatic.rcp`. You are asking something that nixpkgs is not designed to do.
