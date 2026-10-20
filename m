From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libz: enable strictDeps, __structuredAttrs
Date: Tue, 20 Oct 2026 09:25:20 +0000
Message-ID: <575503.r5583199312@nixpkgs.nixlore.dev>
In-Reply-To: <575503@nixpkgs.nixlore.dev>
References: <575503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575503#pullrequestreview-5583199312
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No change in CA hashes of the outputs (on `x86_64-linux`) and it looks like the Darwin input is in the right place for `strictDeps`.

Reviewed-by: SFrijters <SFrijters@users.noreply.github.com>
