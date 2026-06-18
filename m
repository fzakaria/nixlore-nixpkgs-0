From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabba: init at 0.15.0
Date: Thu, 18 Jun 2026 07:47:50 +0000
Message-ID: <532685.r4522823676@nixpkgs.nixlore.dev>
In-Reply-To: <532685@nixpkgs.nixlore.dev>
References: <532685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532685#pullrequestreview-4522823676
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x84-64-linux`, `aarch64-linux`
- [x] executables tested on `x86_64-linux`
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.
- [ ] ~~build time only dependencies are declared in `nativeBuildInputs`~~
- [x] source is fetched from an official or trusted location
- [x] source is fetched using the appropriate function
- [ ] ~~the motives for any special packaging choices are documented~~
- [x] the list of `phases` is not overridden
- [ ] ~~when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.~~
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~
- [x] ran `nixpkgs-review` on this PR

Reviewed-by: sotormd <sotormd@users.noreply.github.com>
