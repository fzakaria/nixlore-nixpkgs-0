From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keymapp: segfault in ld-linux at startup on nixos-unstable (works on 3e2cf88)
Date: Thu, 12 Nov 2026 22:08:07 +0000
Message-ID: <578860.c6837264610@nixpkgs.nixlore.dev>
In-Reply-To: <578860@nixpkgs.nixlore.dev>
References: <578860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578860#issuecomment-6837264610
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as https://github.com/NixOS/nixpkgs/commit/61a15beb37c81d99aba8837b87f5f160f886fa5b has landed on unstable quite some days ago, workaround to use 0.15.2 again is no longer needed as its the default version again. keymap should work out of the box again.
