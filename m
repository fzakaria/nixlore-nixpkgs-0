From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add manpage for "psql' in postgresql package
Date: Wed, 16 Jul 2025 14:49:27 +0000
Message-ID: <425808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425808
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`man psql` fails. 
`psql --help` is helpful (sic) so it's not a huge problem but there seems to be an existing manpage https://www.manpagez.com/man/1/psql/psql-17.4.php (not sure if that's official or a custom distrib-made manpage), just we dont generate it.

@NixOS/postgres

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425808
