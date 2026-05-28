From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restate: cargoHash produces different hashes on each build
Date: Thu, 28 May 2026 19:31:25 +0000
Message-ID: <525097.c4567524615@nixpkgs.nixlore.dev>
In-Reply-To: <525097@nixpkgs.nixlore.dev>
References: <525097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525097#issuecomment-4567524615
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-prefetch-git --fetch-submodules fetches them non-deterministically, causing hash mismatches

What do you mean non-deterministically? Do you have a diff of what is actually not deterministic? Is there any open issue wrt `nix-prefetch-git`?
