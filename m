From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosOptionsDoc broken documentation example
Date: Sat, 02 Aug 2025 10:49:14 +0000
Message-ID: <430335.c3146429804@nixpkgs.nixlore.dev>
In-Reply-To: <430335@nixpkgs.nixlore.dev>
References: <430335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430335#issuecomment-3146429804
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try using `evalModules` directly and add `pkgs` or other components to simulate enough of NixOS.
