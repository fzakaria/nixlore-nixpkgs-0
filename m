From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: unbreak
Date: Wed, 05 Nov 2025 00:13:32 +0000
Message-ID: <458647.c3488513979@nixpkgs.nixlore.dev>
In-Reply-To: <458647@nixpkgs.nixlore.dev>
References: <458647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458647#issuecomment-3488513979
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a fix for biome v1.9.4 too, and switched to a real patch from substituteInPlace. Tested `nix fmt` locally, works.
