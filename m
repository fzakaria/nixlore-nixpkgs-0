From: "ZainKergaye" <ZainKergaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 2.1.0 -> 2.1.1
Date: Sat, 04 Jul 2026 17:59:53 +0000
Message-ID: <538375.c4883319254@nixpkgs.nixlore.dev>
In-Reply-To: <538375@nixpkgs.nixlore.dev>
References: <538375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538375#issuecomment-4883319254
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing some [digging](https://github.com/NixOS/nixpkgs/pull/233386), the `no-settings.nix` test was added just from another unrelated issue. This was 3 years ago, I'm tempted to just remove the test and see how it goes from there. I see the relevant people to these tests are @chkno and @doronbehar
