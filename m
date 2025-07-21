From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add manpage for "psql' in postgresql package
Date: Mon, 21 Jul 2025 14:27:10 +0000
Message-ID: <425808.c3097016840@nixpkgs.nixlore.dev>
In-Reply-To: <425808@nixpkgs.nixlore.dev>
References: <425808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425808#issuecomment-3097016840
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do build manpages for postgresql. They are in the `man` output. This also has a manpage for `psql`:

```
/nix/store/15sqf4g17as61whwvwqcylx4sva9gsw3-postgresql-17.5-man/share/man/man1/psql.1.gz
```
