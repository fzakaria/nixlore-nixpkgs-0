From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: clarify minio situation in release notes
Date: Sun, 03 May 2026 18:34:03 +0000
Message-ID: <516173.c4366872307@nixpkgs.nixlore.dev>
In-Reply-To: <516173@nixpkgs.nixlore.dev>
References: <516173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516173#issuecomment-4366872307
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm honestly not quite sure yet what that package even was but looking at the removal in #486146 i also noticed that there is the following throw which probably should be adjusted as well.

https://github.com/NixOS/nixpkgs/blob/9297024944de912166586cffb7151b838fbb9955/pkgs/top-level/aliases.nix#L1392
