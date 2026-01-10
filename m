From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] various: remove from xorg namespace
Date: Sat, 10 Jan 2026 15:41:19 +0000
Message-ID: <478700.c3733054072@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700#issuecomment-3733054072
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a relevant piece of context is that the components in the `xorg` namespace used to have completely coordinated releases when the namespace was added, but now they don't seem to.

> Maintainers for individual modules are able to release their subsystems as needed, rather than waiting up to a year or more for a monolithic release.
