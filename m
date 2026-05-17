From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: move to pkgs/by-name
Date: Sun, 17 May 2026 18:01:45 +0000
Message-ID: <521223.r4306061290@nixpkgs.nixlore.dev>
In-Reply-To: <521223@nixpkgs.nixlore.dev>
References: <521223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521223#pullrequestreview-4306061290
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ideally, yes, but that doesn't work here because generic.nix can't be referenced from another by-name directory.

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
