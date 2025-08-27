From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Wed, 27 Aug 2025 17:45:33 +0000
Message-ID: <437567.c3229155441@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#issuecomment-3229155441
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what i know hydra does not build passthru and ci does not check it so that would mean that the man pages would no longer be tested and build by hydra and ci.
