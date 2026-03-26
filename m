From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: rename mariadb exes due to deprecation
Date: Thu, 26 Mar 2026 12:01:43 +0000
Message-ID: <461420.c4134068242@nixpkgs.nixlore.dev>
In-Reply-To: <461420@nixpkgs.nixlore.dev>
References: <461420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461420#issuecomment-4134068242
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

` nix run .#nixosTests.mariadb-galera.mariadb_114.driver` and `nix run .#nixosTests.mysql.mariadb_1011.driver` Passes
