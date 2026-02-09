From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbladerf: rename from libbladeRF, enable structuredAttrs & strictDeps
Date: Mon, 09 Feb 2026 09:37:44 +0000
Message-ID: <488485.r3772234525@nixpkgs.nixlore.dev>
In-Reply-To: <488485@nixpkgs.nixlore.dev>
References: <488485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488485#pullrequestreview-3772234525
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dump1090-fa is build failure is unrelated: https://github.com/NixOS/nixpkgs/issues/488592

Confirm that it's unrelated, should be fixed by #488665 now.

Moreover I agree that a warning in `aliases.nix` to start the deprecation wouldn't harm.
