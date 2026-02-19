From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: zlib: switch to CMake
Date: Thu, 19 Feb 2026 22:59:01 +0000
Message-ID: <491862.c3930624008@nixpkgs.nixlore.dev>
In-Reply-To: <491862@nixpkgs.nixlore.dev>
References: <491862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491862#issuecomment-3930624008
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a good tool to visualize those types of dependencies? I'm trying to hand trace my way through the codebase, but that is very long and tedious. The place where the cycle appears is not giving me any obvious cycle, so I'm trying to comb through every line of every file.
