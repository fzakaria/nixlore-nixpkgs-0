From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Make callPackage observe `<pkg>.override.argSelectors` and by-name-overlay manage `arg-selectors.nix` and siblings
Date: Sun, 02 Nov 2025 13:40:24 +0000
Message-ID: <455805.c3477971446@nixpkgs.nixlore.dev>
In-Reply-To: <455805@nixpkgs.nixlore.dev>
References: <455805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455805#issuecomment-3477971446
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(ccing myself as highly relevant to my goals for 26.05! I think the cumulative desiderata for a full migration of everything to `by-name` point towards a holistic solution that would be more radical than this and hopefully more ergonomic while maintaining good compatibility, but I am very happy to see this part of the design space explored.)
