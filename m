From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mistral-vibe: 2.23.3 -> 2.24.0
Date: Fri, 07 Aug 2026 21:36:25 +0000
Message-ID: <549949.c5222242859@nixpkgs.nixlore.dev>
In-Reply-To: <549949@nixpkgs.nixlore.dev>
References: <549949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549949#issuecomment-5222242859
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage I tweaked the list of tests (according to your report).

Hi! Thanks. It still fails on darwin unfortunately.

> I still don't know why on my machine with `nixpkgs-review` it wasn't detected. I must have something not correctly setup, I guess.

Either it ran against an older revision, or some sandbox relaxing issue.
