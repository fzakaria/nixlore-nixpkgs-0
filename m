From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotenvx: 1.68.0 -> 1.71.0
Date: Wed, 03 Jun 2026 05:36:22 +0000
Message-ID: <527288.r4415746351@nixpkgs.nixlore.dev>
In-Reply-To: <527288@nixpkgs.nixlore.dev>
References: <527288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527288#pullrequestreview-4415746351
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Between v1.68.1 and v1.71.0, they rebranded its Ops/Vlt feature to "Dotenvx Armor" - including an internal rename of `ops` to `vlt` - and added optional `--token` automation support for Armor users. It also removed the deprecated `opsOff` option in favor of `noOps` and made minor messaging improvements for armored keys.

Reviewed-by: kaynetik <kaynetik@users.noreply.github.com>
