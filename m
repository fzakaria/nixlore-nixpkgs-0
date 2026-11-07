From: "AndrewBastin" <AndrewBastin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cursor-cli: SIGSEGV on startup with patchelf 0.19.2 (autoPatchelf corrupts bundled node)
Date: Sat, 07 Nov 2026 17:56:37 +0000
Message-ID: <579143.c6710983235@nixpkgs.nixlore.dev>
In-Reply-To: <579143@nixpkgs.nixlore.dev>
References: <579143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579143#issuecomment-6710983235
X-GitHub-Login: AndrewBastin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just merged in #574219, the latest bump in the PR seems to have fixed the issue. Maybe we can close this as this should be cleared now ?
