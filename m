From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Sun, 14 Jun 2026 12:13:14 +0000
Message-ID: <531037.c4701706598@nixpkgs.nixlore.dev>
In-Reply-To: <531037@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#issuecomment-4701706598
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to add some VM functionality test, but that's a thing for the future.

I have a (very bare) VM test in my flake: https://github.com/LordGrimmauld/run0-sudo-shim/blob/9eb571a3fa3a3ad441822838580b78d40d87f37d/flake.nix#L112-L145
You could just copy that.
I plan to add more VM testing, but that test has the happy path at least.
