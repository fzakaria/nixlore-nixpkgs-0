From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deltalake: 1.4.2 -> 1.6.2
Date: Sun, 09 Aug 2026 09:58:09 +0000
Message-ID: <550456.c5230915240@nixpkgs.nixlore.dev>
In-Reply-To: <550456@nixpkgs.nixlore.dev>
References: <550456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550456#issuecomment-5230915240
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we at least ask upstream to commit the cargo lock ? That's a lot of lines added to nixpkgs otherwise

Apparently they followed Rust's guidelines and removed it: https://github.com/delta-io/delta-rs/pull/1001
Should we ask them to put it back?
