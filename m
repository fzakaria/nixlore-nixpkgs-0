From: "PhilipJohnBasile" <PhilipJohnBasile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vecstore: init at 0.1.0-unstable-2026-09-01
Date: Tue, 21 Oct 2025 05:56:50 +0000
Message-ID: <454087.c3424819121@nixpkgs.nixlore.dev>
In-Reply-To: <454087@nixpkgs.nixlore.dev>
References: <454087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454087#issuecomment-3424819121
X-GitHub-Login: PhilipJohnBasile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I've addressed both points:

1. ✅ Added myself to `maintainer-list.nix` as `philipjohnbasile`
2. ✅ Updated `package.nix` to reference the maintainer

Regarding nixfmt formatting: I don't currently have Nix installed locally, so I wasn't able to run nixfmt. Would you be able to help with the formatting, or should I install Nix and format it myself in a follow-up commit?
