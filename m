From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: only patch Python scripts for native compilation to prevent infinite recursion
Date: Tue, 17 Nov 2026 18:06:46 +0000
Message-ID: <589599.c6956620040@nixpkgs.nixlore.dev>
In-Reply-To: <589599@nixpkgs.nixlore.dev>
References: <589599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589599#issuecomment-6956620040
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this can go into master since it doesn't affect native compilation. That will still make it into the release, right?
