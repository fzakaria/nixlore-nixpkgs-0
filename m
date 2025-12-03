From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iocaine: 2.5.1 -> 3.0.1
Date: Wed, 03 Dec 2025 19:17:46 +0000
Message-ID: <467331.c3608448404@nixpkgs.nixlore.dev>
In-Reply-To: <467331@nixpkgs.nixlore.dev>
References: <467331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467331#issuecomment-3608448404
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably fine in terms of new version working (albeit didn't test, I'm on mobile), but what is problematic that it's a large breaking change, requiring pretty much a new configuration file. Will have to figure how to deal with that. It may necessitate a new package, pretty much.

Merging this as is would break my own personal infrastructure.
