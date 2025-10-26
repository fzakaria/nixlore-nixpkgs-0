From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] double-conversion: add pkg-config and testing
Date: Sun, 26 Oct 2025 23:28:12 +0000
Message-ID: <456027.c3449010363@nixpkgs.nixlore.dev>
In-Reply-To: <456027@nixpkgs.nixlore.dev>
References: <456027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456027#issuecomment-3449010363
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that a real inclination? (First I've heard of it)

anything that depends on nixpkgs is already pretty custom as it depends on a lot of potential setup (various build books and patches to support new ISA or compilers etc...). 

It's odd to have a large portion of the libraries support pkg-config and another set arbitrarily not. 

Shouldn't the goal of nixpkgs be packaging the worlds software AND making it nicer to use ?
(The beauty of patching, overlays and additions). 

As always, I'm happy to defer here. I think it's a worthwhile improvement but I'm contributing it out of good will as a follow up from other contributions. If it lingers 🤷‍♂️🥲🫠
🫡
