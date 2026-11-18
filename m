From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 0-unstable-2026-11-03 -> 0-unstable-2026-11-17
Date: Wed, 18 Nov 2026 08:35:12 +0000
Message-ID: <589449.c6973349221@nixpkgs.nixlore.dev>
In-Reply-To: <589449@nixpkgs.nixlore.dev>
References: <589449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589449#issuecomment-6973349221
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and what's the answer here for 26.05?
> 
> 'just' migrating the queue runner now, fast, is not possible.

As the Rust rewrite was technically a "breaking change", I considered any backporting operation to be out of scope.
