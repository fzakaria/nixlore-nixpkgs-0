From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oscar: nix run fails
Date: Sun, 05 Jul 2026 10:34:11 +0000
Message-ID: <538600.c4885696042@nixpkgs.nixlore.dev>
In-Reply-To: <538600@nixpkgs.nixlore.dev>
References: <538600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538600#issuecomment-4885696042
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the resulting binary is called `OSCAR20` now and should either be renamed or `meta.mainProgram` be updated to point to the new name.
