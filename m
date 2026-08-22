From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: can't compile from source when sandboxed on aarch64-darwin (Tahoe)
Date: Sat, 22 Aug 2026 13:39:24 +0000
Message-ID: <520441.c5380702832@nixpkgs.nixlore.dev>
In-Reply-To: <520441@nixpkgs.nixlore.dev>
References: <520441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520441#issuecomment-5380702832
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Feyorsh sorry for the slow reply. Your fix works great - I removed my extra-sandbox-paths and can still build emacs now.
