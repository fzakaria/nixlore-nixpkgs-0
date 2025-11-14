From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ical: 11.1.0 -> 12.1.0
Date: Fri, 14 Nov 2025 15:49:31 +0000
Message-ID: <461332.c3533390661@nixpkgs.nixlore.dev>
In-Reply-To: <461332@nixpkgs.nixlore.dev>
References: <461332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461332#issuecomment-3533390661
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a bad hash when trying to build this:
```
error: hash mismatch in fixed-output derivation '/nix/store/x6p2h0vcqwwr38yvfapf4pji5awdqymf-source.drv':
         specified: sha256-0qIS6fJsiJoM5FCvwhKoLUqRYQ0TelrtNMKkgtZ8UIU=
            got:    sha256-n7aZM/HDBMl+SistDHCdWiPTJM/
```
