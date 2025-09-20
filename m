From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Some CMake v4 fixes
Date: Sat, 20 Sep 2025 23:48:45 +0000
Message-ID: <444660.c3315369896@nixpkgs.nixlore.dev>
In-Reply-To: <444660@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660#issuecomment-3315369896
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this is why the Thrift tests are not having issues:

```
thrift> Running phase: checkPhase
thrift> Test project /nix/var/nix/b/2l1yglc532h6rcphm2bcwzj0q3/source/build
thrift> No tests were found!!!
```
