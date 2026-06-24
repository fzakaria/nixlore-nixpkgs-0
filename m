From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openai: 2.33.0 -> 2.38.0, python3Packages.openai-agents: 0.6.9 -> 0.17.4
Date: Wed, 24 Jun 2026 09:31:49 +0000
Message-ID: <534727.c4787823577@nixpkgs.nixlore.dev>
In-Reply-To: <534727@nixpkgs.nixlore.dev>
References: <534727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534727#issuecomment-4787823577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already got an update for openai-agents on staging-next but that is missing the optional-dependencies change. We should probably rebase on staging-next and fix the merge conflicts https://github.com/NixOS/nixpkgs/commit/9f4df694e5b05a13059e1db13ae98d297ac05b5c
