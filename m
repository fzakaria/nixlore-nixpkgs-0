From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] afew: 3.0.1 -> 4.0.1
Date: Thu, 16 Jul 2026 15:43:11 +0000
Message-ID: <541691.c4993822190@nixpkgs.nixlore.dev>
In-Reply-To: <541691@nixpkgs.nixlore.dev>
References: <541691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541691#issuecomment-4993822190
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I released 4.0.1, switching to pyproject.toml.

I pushed two commits, bumping to that and also cleaning up the expression a bit (less `with`-statements, using `build-system` and `dependencies`).
