From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Handling the loss of overridability during by-name migrations
Date: Wed, 26 Aug 2026 02:18:16 +0000
Message-ID: <537188.c5419677464@nixpkgs.nixlore.dev>
In-Reply-To: <537188@nixpkgs.nixlore.dev>
References: <537188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537188#issuecomment-5419677464
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think things like this are best:
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ll/llama-cpp-cuda/package.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nixpkgs-reviewFull/package.nix
