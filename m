From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fishPlugins.forgit: awk not found
Date: Sun, 03 Aug 2025 01:02:50 +0000
Message-ID: <430441.c3146890515@nixpkgs.nixlore.dev>
In-Reply-To: <430441@nixpkgs.nixlore.dev>
References: <430441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430441#issuecomment-3146890515
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like awk needs to be substituted with the binary from nixpkgs, in order to work properly.
Ive just had a daughter and wont be able to make a PR myself, i should be able to review one if anyone has time for this.
