From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credo: init at 1.7.15
Date: Mon, 12 Jan 2026 19:33:37 +0000
Message-ID: <478013.c3740172714@nixpkgs.nixlore.dev>
In-Reply-To: <478013@nixpkgs.nixlore.dev>
References: <478013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478013#issuecomment-3740172714
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
mix-deps-credo-aarch64-darwin> building '/nix/store/m6ajfligfvqhm5fgkmhnb0gfmm9mhiy5-mix-deps-credo-1.7.15.drv'
mix-deps-credo-aarch64-darwin> Running phase: unpackPhase
mix-deps-credo-aarch64-darwin> unpacking source archive /nix/store/vc9rjvq9p32i52qv0dvpimwvq79kr7bl-source
mix-deps-credo-aarch64-darwin> source root is source
mix-deps-credo-aarch64-darwin> Running phase: patchPhase
mix-deps-credo-aarch64-darwin> Running phase: updateAutotoolsGnuConfigScriptsPhase
mix-deps-credo-aarch64-darwin> Running phase: configurePhase
mix-deps-credo-aarch64-darwin> Running phase: installPhase
mix-deps-credo-aarch64-darwin> Failed to check for new Hex version
mix-deps-credo-aarch64-darwin> Failed to fetch record for bunt from registry (using cache instead)
mix-deps-credo-aarch64-darwin> {:failed_connect, [{:to_address, {~c"repo.hex.pm", 443}}, {:inet, [:inet], :econnrefused}]}
mix-deps-credo-aarch64-darwin> {:failed_connect, [{:to_address, {~c"repo.hex.pm", 443}}, {:inet, [:inet], :econnrefused}]}
mix-deps-credo-aarch64-darwin> Failed to fetch record for file_system from registry (using cache instead)
mix-deps-credo-aarch64-darwin> {:failed_connect, [{:to_address, {~c"repo.hex.pm", 443}}, {:inet, [:inet], :econnrefused}]}
mix-deps-credo-aarch64-darwin> Failed to fetch record for jason from registry (using cache instead)
mix-deps-credo-aarch64-darwin> {:failed_connect, [{:to_address, {~c"repo.hex.pm", 443}}, {:inet, [:inet], :econnrefused}]}
mix-deps-credo-aarch64-darwin> ** (Mix) Unknown package bunt in lockfile
```
