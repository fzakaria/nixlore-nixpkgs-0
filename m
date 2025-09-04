From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce multiple versions of ZLS
Date: Thu, 04 Sep 2025 15:21:06 +0000
Message-ID: <438854.c3254213541@nixpkgs.nixlore.dev>
In-Reply-To: <438854@nixpkgs.nixlore.dev>
References: <438854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438854#issuecomment-3254213541
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that zls versions should all be in one "zls" directory like zig rather than separated, that should also make updating zls package easier.

Makes sense to me. Newest change shares nix expressions between 0.14 and 0.15
