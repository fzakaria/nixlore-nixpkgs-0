From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: support --specialisation for build-vm{,with-bootloader}
Date: Tue, 01 Sep 2026 21:47:13 +0000
Message-ID: <558909.c5500876391@nixpkgs.nixlore.dev>
In-Reply-To: <558909@nixpkgs.nixlore.dev>
References: <558909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558909#issuecomment-5500876391
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be possible I'd think, as we we are still just evaluating a system.build attribute in the end. I won't have time to work on this myself anytime soon, but happy to review and support if one of you wants to tackle it
