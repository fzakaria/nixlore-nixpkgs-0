From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfr: build from source
Date: Mon, 17 Aug 2026 16:36:12 +0000
Message-ID: <509333.c5317762159@nixpkgs.nixlore.dev>
In-Reply-To: <509333@nixpkgs.nixlore.dev>
References: <509333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509333#issuecomment-5317762159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
   maven-deps-cfr> [INFO] Building jar: /nix/build/nix-5558-2305809000/source/target/cfr-0.152-javadoc.jar
  maven-deps-cfr> [INFO] ------------------------------------------------------------------------
  maven-deps-cfr> [INFO] BUILD SUCCESS
  maven-deps-cfr> [INFO] ------------------------------------------------------------------------
  maven-deps-cfr> [INFO] Total time:  23.672 s
  maven-deps-cfr> [INFO] Finished at: 2026-08-17T16:25:18Z
  maven-deps-cfr> [INFO] ------------------------------------------------------------------------
  maven-deps-cfr> Running phase: installPhase
  error: hash mismatch in fixed-output derivation '/nix/store/b205hp6qllpr1dp2prjjx1k0md80cjs8-maven-deps-cfr-0.152.drv':
           specified: sha256-PmTltYQzdla3d3ozh1QBXAlnMcy/0SxknRFN9ULdszY=
              got:    sha256-JvmOCMmZJIeIaYkGvhwRPGK/Q1LCHSVJFRF7WIBJFDg=
  error: Cannot build '/nix/store/ga0l9i07whinm9jb90lf6h0nspp8dqb9-cfr-0.152.drv'.
```
