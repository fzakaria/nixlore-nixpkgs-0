From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frostwire-bin: migrate to by-name, modernize, use replace-fail, add patchShebangs
Date: Fri, 07 Aug 2026 19:41:54 +0000
Message-ID: <530762.r4886051388@nixpkgs.nixlore.dev>
In-Reply-To: <530762@nixpkgs.nixlore.dev>
References: <530762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530762#pullrequestreview-4886051388
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Still doesn't work.

```
$ /nix/store/qvhvys453p6yrx7070j59c61zb7vydmk-frostwire-6.13.3/bin/frostwire
/nix/store/qvhvys453p6yrx7070j59c61zb7vydmk-frostwire-6.13.3/bin/frostwire: /nix/store/qvhvys453p6yrx7070j59c61zb7vydmk-frostwire-6.13.3/share/frostwire/frostwire: /bin/bash: bad interpreter: No such file or directory
```
