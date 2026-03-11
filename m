From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.setuptools-rust: Revert "adjust setupHook inclusion condition"
Date: Wed, 11 Mar 2026 01:26:05 +0000
Message-ID: <482866.c4035540585@nixpkgs.nixlore.dev>
In-Reply-To: <482866@nixpkgs.nixlore.dev>
References: <482866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482866#issuecomment-4035540585
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann I've implemented a workaround in https://github.com/pyproject-nix/pyproject.nix/pull/420. Could you test this and see if it fixes the problem for you?
