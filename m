From: "StevenACoffman" <StevenACoffman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cue: ldflags version injection is now a no-op
Date: Tue, 07 Apr 2026 17:55:40 +0000
Message-ID: <496528.c4201136958@nixpkgs.nixlore.dev>
In-Reply-To: <496528@nixpkgs.nixlore.dev>
References: <496528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496528#issuecomment-4201136958
X-GitHub-Login: StevenACoffman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mvdan You may be interested in how @stapelberg uses go-vcs-stamping: https://github.com/stapelberg/nix/blob/main/go-vcs-stamping.nix which is described in detail here:
https://michael.stapelberg.ch/posts/2026-04-05-stamp-it-all-programs-must-report-their-version/
