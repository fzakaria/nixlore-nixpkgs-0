From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 0-unstable-2026-01-27 -> 0-unstable-2026-03-13
Date: Sun, 08 Mar 2026 23:36:07 +0000
Message-ID: <488364.c4020262878@nixpkgs.nixlore.dev>
In-Reply-To: <488364@nixpkgs.nixlore.dev>
References: <488364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488364#issuecomment-4020262878
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated the PR.

Update to the latest version required several build changes.
Graphite can now be built using a single derivation, and the build logic has been simplified in a few places (possible due to changes upstream).
