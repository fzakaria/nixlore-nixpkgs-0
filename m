From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eb-garamond: switch to installFonts
Date: Tue, 03 Mar 2026 15:25:11 +0000
Message-ID: <496174.r3883325709@nixpkgs.nixlore.dev>
In-Reply-To: <496174@nixpkgs.nixlore.dev>
References: <496174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496174#pullrequestreview-3883325709
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to keep the `installPhase` empty (modulo the `runHook`s)?
