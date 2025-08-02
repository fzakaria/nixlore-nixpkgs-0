From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove-references-to: Fix sanitizing headers when filenames have spaces in
Date: Sat, 02 Aug 2025 09:07:41 +0000
Message-ID: <429882.c3146379869@nixpkgs.nixlore.dev>
In-Reply-To: <429882@nixpkgs.nixlore.dev>
References: <429882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429882#issuecomment-3146379869
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agh sorry, I ran into the issue here but forgot to post about it. I have a simplified patch that should fix these that I'm planning to put up but I'd expect that this will indeed fix it too and the failures are preexisting or flaky.
