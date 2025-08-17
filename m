From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking/firewall-nftables: add extraInputRulesEarly to enable drop rules
Date: Sun, 17 Aug 2025 13:32:37 +0000
Message-ID: <432491.c3194390050@nixpkgs.nixlore.dev>
In-Reply-To: <432491@nixpkgs.nixlore.dev>
References: <432491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432491#issuecomment-3194390050
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With messy I meant the `mkOrder 300 [ their rules ]`(the consumers of the module) thing, but if it's fine for others I am fine with it ;)
