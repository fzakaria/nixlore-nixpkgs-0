From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Switch Livebook from erlang 27 full to erlang 28 minimal
Date: Mon, 11 Aug 2025 05:01:45 +0000
Message-ID: <428666.c3173278885@nixpkgs.nixlore.dev>
In-Reply-To: <428666@nixpkgs.nixlore.dev>
References: <428666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428666#issuecomment-3173278885
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazing! Reducing the size like this is pretty neat. I wonder if this applies in other places as well?

Works locally with `nix run github:scvalex/nixpkgs/livebook-erlang-minimal#livebook -- start`.
