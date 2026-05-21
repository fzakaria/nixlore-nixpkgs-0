From: "lavender-sys" <lavender-sys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 7.9.3970.67 -> 8.0.4033.26
Date: Thu, 21 May 2026 18:43:14 +0000
Message-ID: <522590.c4511677254@nixpkgs.nixlore.dev>
In-Reply-To: <522590@nixpkgs.nixlore.dev>
References: <522590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522590#issuecomment-4511677254
X-GitHub-Login: lavender-sys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use this on NixOS 25.11 but I always get this, any ideas? 
```
❯ vivaldi
'Proprietary media' support is not installed. Attempting to fix this for the next restart.
/nix/store/h9zxlrmpdpjrvjsxhw0a1yzqq1vzncb5-vivaldi-8.0.4033.26/bin/.vivaldi-wrapped: error while loading shared libraries: libffmpeg.so: cannot open shared object file: No such file or directory
```
