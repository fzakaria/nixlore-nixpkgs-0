From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible-lint: build_failure: outdated dependency - ansible-compat>=25.8.0 not satisfied by version 25.1.5
Date: Tue, 18 Nov 2025 10:12:39 +0000
Message-ID: <460422.c3546669569@nixpkgs.nixlore.dev>
In-Reply-To: <460422@nixpkgs.nixlore.dev>
References: <460422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460422#issuecomment-3546669569
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn’t we just revert the whole thing?
I mean why backport feature releases to stable?
IMO this should be reserved for bug fixes and maybe new packages.
