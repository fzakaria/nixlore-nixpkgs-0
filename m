From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/caddy: drop `withPlugins` test path
Date: Wed, 03 Jun 2026 22:54:42 +0000
Message-ID: <524860.c4617379061@nixpkgs.nixlore.dev>
In-Reply-To: <524860@nixpkgs.nixlore.dev>
References: <524860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524860#issuecomment-4617379061
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or convert it to a passthru build test, otherwise there's a pretty high chance of bitrot.
