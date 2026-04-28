From: "nicksloan" <nicksloan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: direnv
Date: Tue, 28 Apr 2026 16:32:13 +0000
Message-ID: <513019.c4337215942@nixpkgs.nixlore.dev>
In-Reply-To: <513019@nixpkgs.nixlore.dev>
References: <513019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513019#issuecomment-4337215942
X-GitHub-Login: nicksloan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry. I didn't mean to come off that way. I'm using Nix on macOS, and I haven't had many problems in the few years I've been doing it, so I don't yet have a good mental model for the path these things take to release. 

Seeing that the patch was being applied to zsh, and knowing that my zsh comes from macOS, it's not clear to me how this will fix it for me. Perhaps nix uses its own zsh when building direnv though. Mainly just looking to understand how the pieces fit together better.
