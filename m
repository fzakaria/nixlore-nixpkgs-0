From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add pname
Date: Tue, 03 Feb 2026 22:37:15 +0000
Message-ID: <486705.rc2761297120@nixpkgs.nixlore.dev>
In-Reply-To: <486705.rc2761233369@nixpkgs.nixlore.dev>
References: <486705@nixpkgs.nixlore.dev> <486705.rc2761233369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486705#discussion_r2761297120
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathematica/package.nix b/pkgs/by-name/ma/mathematica/package.nix

Oh, that explains it. Versions need to start with a number though, so having cuda support as the first option might not be the best idea.
