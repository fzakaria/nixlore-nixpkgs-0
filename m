From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: use oo7 for Secret portal
Date: Tue, 07 Jul 2026 17:27:44 +0000
Message-ID: <539086.c4906585615@nixpkgs.nixlore.dev>
In-Reply-To: <539086@nixpkgs.nixlore.dev>
References: <539086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539086#issuecomment-4906585615
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Totally optional but can you think of any tests related to OO7 that we can add to <nixpkgs/nixos/tests/cosmic/>?

We could, but only if there is a testing gap introduced by nixos abstractions. I'd prefer to leave the testing to upstream.

Does gnomeKeyring have any tests?
