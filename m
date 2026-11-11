From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upki: 1.0.1 -> 1.0.2
Date: Wed, 11 Nov 2026 19:52:13 +0000
Message-ID: <586869.rc4542589110@nixpkgs.nixlore.dev>
In-Reply-To: <586869.patch.7644aaee3bd0@nixpkgs.nixlore.dev>
References: <586869@nixpkgs.nixlore.dev> <586869.patch.7644aaee3bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586869#discussion_r4542589110
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix

There's a different PR that's trying to modify this into `nativeCheckInputs = [ cacert ]` if you want to do that now
