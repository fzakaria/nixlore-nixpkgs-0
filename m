From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cffsubr: 0.3.0 -> 0.4.0
Date: Thu, 11 Dec 2025 15:47:37 +0000
Message-ID: <469915.c3642553556@nixpkgs.nixlore.dev>
In-Reply-To: <469915@nixpkgs.nixlore.dev>
References: <469915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469915#issuecomment-3642553556
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [ ] any change of upstream are verified
- [x] the motives for any special packaging choices are documented
- [x] all depending packages build
- ~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~
- ~patches that are remotely available are fetched rather than vendored~

##### Possible improvements

##### Comments

Release notes says "Update to afdko 4.0.3". afdko is currently at 4.0.2 in nixpkgs.
