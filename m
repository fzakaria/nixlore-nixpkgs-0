From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libsigcxx*: add explicit version suffix to attr, enable structuredAttrs and strictDeps, move to pkgs/by-name
Date: Sat, 19 Sep 2026 17:28:11 +0000
Message-ID: <560126.c5743919833@nixpkgs.nixlore.dev>
In-Reply-To: <560126@nixpkgs.nixlore.dev>
References: <560126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560126#issuecomment-5743919833
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that `strictDeps`/`structuredAttrs` don't change the outputs of the two libraries and the attribute replacements look okay as well.
