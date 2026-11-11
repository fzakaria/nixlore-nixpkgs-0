From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-avahi-cname: init module
Date: Wed, 11 Nov 2026 02:39:57 +0000
Message-ID: <489685.c6785380510@nixpkgs.nixlore.dev>
In-Reply-To: <489685@nixpkgs.nixlore.dev>
References: <489685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489685#issuecomment-6785380510
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/580397 was merged, the tests for `subdomain-reply` mode now pass when more than one unique subdomain query is made.
