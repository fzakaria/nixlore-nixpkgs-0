From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/vaultwarden: enable TLS
Date: Wed, 31 Dec 2025 10:22:04 +0000
Message-ID: <472563.c3701919207@nixpkgs.nixlore.dev>
In-Reply-To: <472563@nixpkgs.nixlore.dev>
References: <472563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472563#issuecomment-3701919207
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd also suggest that you change commit message to `nixosTests.vaultwarden: enable TLS` to better reflect _how_ the test is fixed.

Especially since the test is now also broken in another way after merging https://github.com/NixOS/nixpkgs/pull/474836.
