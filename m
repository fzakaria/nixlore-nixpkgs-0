From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] routinator: 0.15.3 -> 0.16.2
Date: Sat, 28 Nov 2026 11:55:44 +0000
Message-ID: <594548.c7238875097@nixpkgs.nixlore.dev>
In-Reply-To: <594548@nixpkgs.nixlore.dev>
References: <594548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594548#issuecomment-7238875097
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not that familiar with the package and it does contain breaking changes, but given that there is a security update (#593234) and we're still in beta i would strongly lean towards doing this backport anyway.
