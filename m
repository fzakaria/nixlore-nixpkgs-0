From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miracle-wm: 0.5.2-unstable-2025-07-06 -> 0.6.2
Date: Wed, 23 Jul 2025 20:45:24 +0000
Message-ID: <427580.c3110120149@nixpkgs.nixlore.dev>
In-Reply-To: <427580@nixpkgs.nixlore.dev>
References: <427580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427580#issuecomment-3110120149
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was initially changed to an unstable package because 0.5.2 was incompatible with the latest version of Mir. Since that is fixed now by some newer releases, will be reverting this to a release-packaging derivation and change this to be `miracle-wm: 0.5.2-unstable-2025-07-06 -> 0.6.2`.
