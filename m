From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s6: s6-log: fatal: unable to iopause: Invalid argument (macOS)
Date: Wed, 17 Jun 2026 17:00:31 +0000
Message-ID: <529958.c4733129204@nixpkgs.nixlore.dev>
In-Reply-To: <529958@nixpkgs.nixlore.dev>
References: <529958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529958#issuecomment-4733129204
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You said an update broke this, so you can bisect s6 *built with Nix* between the version that worked, and the version that doesn't.
