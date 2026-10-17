From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luarocks-packages-updater: reject invalid output and report failed updates
Date: Sat, 17 Oct 2026 17:09:17 +0000
Message-ID: <574856.c6237288447@nixpkgs.nixlore.dev>
In-Reply-To: <574856@nixpkgs.nixlore.dev>
References: <574856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574856#issuecomment-6237288447
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so this will fail batch updates when one update fails while previously updater would just go on ? might make things harder for occasional contributors.
