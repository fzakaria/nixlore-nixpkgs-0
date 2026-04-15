From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Wed, 15 Apr 2026 11:29:35 +0000
Message-ID: <508784.c4251605291@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4251605291
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/g54fi4m0jrp4a1jii6zp973vd3ra5pbl-agent.tar.gz.drv':
         specified: sha256-C5IX4ffKtCDZ8kp7w3AtesGykISaRqzGDMBHjIY6Ie4=
            got:    sha256-aNbAGeDBICDYigVjPgNTivAearFA6CJ9Oi32M9wQbf4=
error: Cannot build '/nix/store/nmask1i2wwn3ipp9gxz4fg6rn8zbnkb0-dashboard-v3-add.patch.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s9w8lfcpprgb3dzwnpazaz31gdn3pq2f-dashboard-v3-add.patch
error: Build failed due to failed dependency
error: Cannot build '/nix/store/lxgzijawd3p5w3d5s8lrn5jvy515nm8i-netdata-2.10.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dip0qsiwvb1n0adfiwlscpfcy5ws2n2k-netdata-2.10.2
error: Build failed due to failed dependency
error: Cannot build '/nix/store/czi93ln30a1g3x0a2vbvbq88x0gy7f42-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y861zjsvi72914hki80zcdkgnzny1jqh-review-shell
error: Build failed due to failed dependency
````
