From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: enable separateDebugInfo (on non-static builds)
Date: Sat, 16 Aug 2025 08:32:05 +0000
Message-ID: <433603.c3193498207@nixpkgs.nixlore.dev>
In-Reply-To: <433603@nixpkgs.nixlore.dev>
References: <433603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433603#issuecomment-3193498207
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libnixxml and nixtract on darwin are either regressions or sandbox-related. Since there is a relevant change for darwin here, this should be investigated.
