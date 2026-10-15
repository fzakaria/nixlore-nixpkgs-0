From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-bundle: 0.9.0 -> 0.12.0
Date: Thu, 15 Oct 2026 09:05:40 +0000
Message-ID: <567563.c6188500012@nixpkgs.nixlore.dev>
In-Reply-To: <567563@nixpkgs.nixlore.dev>
References: <567563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567563#issuecomment-6188500012
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke zed-editor on aarch64-darwin, but we have the fix in #574084.

Gram is also broken on aarch64-darwin.
