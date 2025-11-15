From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building Nix requires upgrading Nix
Date: Sat, 15 Nov 2025 14:15:26 +0000
Message-ID: <461925.c3536528205@nixpkgs.nixlore.dev>
In-Reply-To: <461925@nixpkgs.nixlore.dev>
References: <461925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461925#issuecomment-3536528205
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade to `nixos-25.05` first since that only requires nix 2.3.17.
Then upgrade to current `nixos-unstable` if that's what you intend.
