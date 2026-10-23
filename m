From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-ldap: fix build failure `aarch64-darwin`; python3Packages.ldappool: fix build on aarch64-darwin
Date: Fri, 23 Oct 2026 21:02:10 +0000
Message-ID: <577659.c6374668772@nixpkgs.nixlore.dev>
In-Reply-To: <577659@nixpkgs.nixlore.dev>
References: <577659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577659#issuecomment-6374668772
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: `canaille` build failure 

after rebase, this package failed to build locally. I also observe the same test failures on unstable in hydra -- https://hydra.nixos.org/build/350552263. So failure is not related to this change request
