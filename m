From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arti: 2.7.0 -> 2.8.0
Date: Thu, 05 Nov 2026 16:08:55 +0000
Message-ID: <583505.r5788070257@nixpkgs.nixlore.dev>
In-Reply-To: <583505@nixpkgs.nixlore.dev>
References: <583505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583505#pullrequestreview-5788070257
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested:
- with `curl` as a socks5 proxy to connect to clearnet sites and onion services
- with `tor-browser` as a standalone proxy
- running an onion service
- as a client in a test network as part of `nixosTests.tor`

thank you!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
