From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dos2unix: 7.5.5 -> 7.5.7
Date: Thu, 03 Dec 2026 08:04:38 +0000
Message-ID: <586113.c7371791532@nixpkgs.nixlore.dev>
In-Reply-To: <586113@nixpkgs.nixlore.dev>
References: <586113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586113#issuecomment-7371791532
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/41hd289s52arpwhnsv75q8vp75g2gk3z-dos2unix-7.5.7.tar.gz.drv':
         specified: sha256-dfaSuEhMjCRXmi/9h98WuclCjtlUl+M5OiHRugaXrDM=
            got:    sha256-Zp7icSCucVifY4/joWfW6lT4Yz9asbKCVRvXp8lRDfo=
```
