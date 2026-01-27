From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: warn to drop in the future
Date: Tue, 27 Jan 2026 09:42:12 +0000
Message-ID: <477665.c3804148780@nixpkgs.nixlore.dev>
In-Reply-To: <477665@nixpkgs.nixlore.dev>
References: <477665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477665#issuecomment-3804148780
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could move it to aliases.nix. We already do this for packages like llvmPackages_git that shouldn't be used within Nixpkgs.
