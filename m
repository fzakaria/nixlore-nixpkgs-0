From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts: add coverage script
Date: Tue, 16 Jun 2026 07:47:29 +0000
Message-ID: <530162.c4716169895@nixpkgs.nixlore.dev>
In-Reply-To: <530162@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162#issuecomment-4716169895
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on interesting i thought this was standardized across all fetchers... can you run with `--show-trace` and tell me what derivation it failed on? edit: oh nvm i see fava

edit2: interesting looks like its src is a npm derivation... i see something new everyday lol
