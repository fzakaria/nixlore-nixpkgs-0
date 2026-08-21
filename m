From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchbzr: enable strictDeps, enable structuredAttrs
Date: Fri, 21 Aug 2026 10:01:16 +0000
Message-ID: <552769.c5368408077@nixpkgs.nixlore.dev>
In-Reply-To: <552769@nixpkgs.nixlore.dev>
References: <552769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552769#issuecomment-5368408077
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Invalidated the hash and built `nix-build -A qarte.src` - got the same hash as before.
