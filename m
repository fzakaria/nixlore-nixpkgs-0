From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Piper TTS: add voice packaging, NixOS modules, and HTTP server support
Date: Tue, 28 Jul 2026 21:31:38 +0000
Message-ID: <546341.c5109901718@nixpkgs.nixlore.dev>
In-Reply-To: <546341@nixpkgs.nixlore.dev>
References: <546341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546341#issuecomment-5109901718
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The voices simply have no place in nixpkgs. Then you are letting your LLM loose and do too many things downstream that must happen upstream.

The pace at which you do these changes is relentless and shows NO respect for me, the package maintainer. Changes like these that you don't write, but I am supposed to read is what causes burnout in open source maintainers.
