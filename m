From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.*: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 21:26:32 +0000
Message-ID: <572961.c6113953916@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961#issuecomment-6113953916
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My quick script reported some errors, so i looked up:
- `python3Packages.geoarrow-rust` does not exists, it's `python3Packages.geoarrow-rust-{core,io}`
- `pleroma-bot` is top level??
