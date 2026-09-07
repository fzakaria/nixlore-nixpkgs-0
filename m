From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bs-manager: 1.5.6 -> 1.6.0
Date: Mon, 07 Sep 2026 07:36:56 +0000
Message-ID: <556190.c5566967743@nixpkgs.nixlore.dev>
In-Reply-To: <556190@nixpkgs.nixlore.dev>
References: <556190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556190#issuecomment-5566967743
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, that would only make sense if bs-manager used npm workspaces. The error here is specifically with `extraNpmDeps`. Are there any overrides present?
