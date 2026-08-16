From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Sun, 16 Aug 2026 20:50:29 +0000
Message-ID: <538226.c5309605652@nixpkgs.nixlore.dev>
In-Reply-To: <538226@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#issuecomment-5309605652
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the point about not messing with the Steam package's internals still stands.

I wasn't sure if the setup I came up with above was the proper way to do it, so I haven't moved it here from https://github.com/DrymarchonShaun/nixpkgs/commit/b3bd778b12f992f937755f0ab621c84b8d7f4481, I can if you think it's acceptable.



> Also, to reduce the amount of messing with the Steam package's internals, can the correct `MILLENNIUM_RUNTIME_PATH` be hardcoded at build time? It should be known already.

Possibly, I'll mess with it and see if I can get it to work.
