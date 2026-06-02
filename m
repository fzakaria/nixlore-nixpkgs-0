From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus: Unbounded YAML Metadata Decode via Parsing
Date: Tue, 02 Jun 2026 19:38:20 +0000
Message-ID: <518342.c4606375268@nixpkgs.nixlore.dev>
In-Reply-To: <518342@nixpkgs.nixlore.dev>
References: <518342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518342#issuecomment-4606375268
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `incus-lts` package on nixos-25.11 package has now been marked as vulnerable: #527134

The recommendation is to update to either 7.0 (which is even available via the `incus` package on nixos-25.11) or update to 26.05 and get 7.0 or 7.1 there.
