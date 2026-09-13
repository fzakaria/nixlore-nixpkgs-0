From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Sun, 13 Sep 2026 15:44:41 +0000
Message-ID: <547612.c5654288263@nixpkgs.nixlore.dev>
In-Reply-To: <547612@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#issuecomment-5654288263
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to backport manually, but one of the crates pnpm_12 uses needs rustc 1.97 and nixos stable only has rustc 1.95 :(

I opened a draft PR anyway, so we can discuss there: https://github.com/NixOS/nixpkgs/pull/562923
