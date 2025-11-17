From: "alexstaeding" <alexstaeding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darktable
Date: Mon, 17 Nov 2025 15:34:28 +0000
Message-ID: <456248.c3542491903@nixpkgs.nixlore.dev>
In-Reply-To: <456248@nixpkgs.nixlore.dev>
References: <456248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456248#issuecomment-3542491903
X-GitHub-Login: alexstaeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be fixed with https://hydra.nixos.org/build/313312973

I'm not sure yet what the exact fix was, as there are other failures masking the original problem that make a bisect difficult.
