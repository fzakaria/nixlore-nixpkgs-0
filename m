From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.38 -> 0.0.39-unstable-2026-01-15
Date: Fri, 16 Jan 2026 21:35:15 +0000
Message-ID: <478577.c3761890519@nixpkgs.nixlore.dev>
In-Reply-To: <478577@nixpkgs.nixlore.dev>
References: <478577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478577#issuecomment-3761890519
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin Could you run the `nix-update` script again please? The RPCS3 network protocol version upstream has changed since then which means this version won't be able to connect to the RPCN servers unless it is updated to a newer commit.
