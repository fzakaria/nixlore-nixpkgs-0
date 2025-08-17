From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking/firewall-nftables: add extraInputRulesEarly to enable drop rules
Date: Sun, 17 Aug 2025 13:20:08 +0000
Message-ID: <432491.c3194383345@nixpkgs.nixlore.dev>
In-Reply-To: <432491@nixpkgs.nixlore.dev>
References: <432491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432491#issuecomment-3194383345
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would one prevent this from getting messy when we have to deal with the ordering numbers? In the sudo case, the is probably not the intention for users to add rules to the beginning?
