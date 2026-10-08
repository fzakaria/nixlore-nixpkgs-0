From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] python3Packages: enable structuredAttrs for packages needed for Rust
Date: Thu, 08 Oct 2026 16:09:23 +0000
Message-ID: <546248.c6064058260@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248#issuecomment-6064058260
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stripped the PR down a little bit: all commits that remain, when individually picked onto master, do not change the CA hashes of the outputs of the changed package.
