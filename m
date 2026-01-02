From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita6: init at 6.0.0-prealpha-5a2359089a
Date: Fri, 02 Jan 2026 12:05:34 +0000
Message-ID: <471326.c3705191678@nixpkgs.nixlore.dev>
In-Reply-To: <471326@nixpkgs.nixlore.dev>
References: <471326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471326#issuecomment-3705191678
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The new `krita6/package.nix` file looks nearly identical to `krita/package.nix` so maybe we could use `callPackage` instead of duplicating the code?

Thanks :+1: Pushed a change to reuse the code
