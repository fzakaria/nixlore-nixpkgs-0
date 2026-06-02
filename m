From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasuite-meet: 1.15.0 -> 1.17.0
Date: Tue, 02 Jun 2026 07:56:08 +0000
Message-ID: <526822.r4407680087@nixpkgs.nixlore.dev>
In-Reply-To: <526822@nixpkgs.nixlore.dev>
References: <526822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526822#pullrequestreview-4407680087
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you update `pkgs/by-name/la/lasuite-meet/mail.nix` also?
NPM hash should be bumped and you can remove the patch for `package-lock.json` as https://github.com/suitenumerique/meet/commit/04f2a9ebdcdfa0862dc8530b06e598c98a01667c as been commited since.

Thanks!
