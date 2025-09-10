From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remctl: quote filename with comment marker
Date: Wed, 10 Sep 2025 12:20:07 +0000
Message-ID: <441740.c3274703199@nixpkgs.nixlore.dev>
In-Reply-To: <441740@nixpkgs.nixlore.dev>
References: <441740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441740#issuecomment-3274703199
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noting that this was fixed upstream later in this commit: https://github.com/rra/remctl/commit/cad43fe0472db09b3f267f0c212d34a23360dc05

I don't think a simple fetchPatch would work here since the source tree has, at a quick glance, diverged quite a bit. Leaving this here as an FYI.
