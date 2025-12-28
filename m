From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyd 2.5.0 -> 2.6.0
Date: Sun, 28 Dec 2025 16:44:06 +0000
Message-ID: <474495.c3694877680@nixpkgs.nixlore.dev>
In-Reply-To: <474495@nixpkgs.nixlore.dev>
References: <474495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474495#issuecomment-3694877680
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a reminder to myself, stuff that should go in the separate PR:

- `mainProgram`
- `versionCheckHook`
- module/package cleanup
- remove unused environment variable
- check on `CAP_SETGID`
