From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethersync: 0.8.0 -> teamtype: 0.9.0; update editor plugins
Date: Fri, 31 Oct 2025 03:08:34 +0000
Message-ID: <456770.c3471127373@nixpkgs.nixlore.dev>
In-Reply-To: <456770@nixpkgs.nixlore.dev>
References: <456770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456770#issuecomment-3471127373
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the files are under target:

```
$ ls target/completions/
_teamtype  teamtype.bash  teamtype.elv  teamtype.fish  _teamtype.ps1

$ ls target/manpages/
teamtype.1  teamtype-client.1  teamtype-join.1  teamtype-share.1
```
