From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: fix `checkPhase` on sandboxed Darwin
Date: Sun, 08 Mar 2026 04:37:31 +0000
Message-ID: <427893.c4018314396@nixpkgs.nixlore.dev>
In-Reply-To: <427893@nixpkgs.nixlore.dev>
References: <427893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427893#issuecomment-4018314396
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still needed, AFAICT. Otherwise I see harfbuzz fail to build in staging.
