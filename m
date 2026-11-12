From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-avahi-cname: init module
Date: Thu, 12 Nov 2026 05:46:47 +0000
Message-ID: <489685.c6815802775@nixpkgs.nixlore.dev>
In-Reply-To: <489685@nixpkgs.nixlore.dev>
References: <489685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489685#issuecomment-6815802775
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For your first change: the title should be `go-avahi-cname: add configuration module`. Writing `init` indicates this is a new _package_ (this is what led me astray).

I have updated the title to make it clearer, but I have kept `init` in it. It aligns with the language specified for commit messages when touching `nixos` and it is commonly used in this type of PR.

https://github.com/NixOS/nixpkgs/blob/e9196963db355deae4272a561af46efe2a47f1bc/nixos/README.md?plain=1#L15-L21
