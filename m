From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/freshrss-extensions: Extensions Broken
Date: Sun, 03 Aug 2025 02:11:14 +0000
Message-ID: <427211.c3146916017@nixpkgs.nixlore.dev>
In-Reply-To: <427211@nixpkgs.nixlore.dev>
References: <427211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427211#issuecomment-3146916017
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be an issue with how upstream handles loading symlinked content in the extensions directory. I'm trying to work out a solution.
