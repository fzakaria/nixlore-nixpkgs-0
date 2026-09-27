From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-26.05] romm: init at 5.2.0; nixos/romm: init
Date: Sun, 27 Sep 2026 18:25:33 +0000
Message-ID: <567581.c5858541961@nixpkgs.nixlore.dev>
In-Reply-To: <567581@nixpkgs.nixlore.dev>
References: <567581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567581#issuecomment-5858541961
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567581 --tests`
Commit: `18bf9a3c3457e267b602dfbc598f75f57b87eda4`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests

  :fast_forward: 3 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 tests built:

- romm.tests.romm
- sqlite3-to-mysql.tests.nixosTest
- sqlite3-to-mysql.tests.version

  :white_check_mark: 14 packages built:

- python313Packages.mysql-connector-python
- python313Packages.parse-crontab
- python313Packages.rq-scheduler
- python313Packages.strsimpy
- python313Packages.zipfile-inflate64
- python314Packages.mysql-connector-python
- python314Packages.parse-crontab
- python314Packages.rq-scheduler
- python314Packages.strsimpy
- python314Packages.zipfile-inflate64
- rahasher
- romm
- sqlit-tui
- sqlite3-to-mysql

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests

  :fast_forward: 3 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 tests built:

- romm.tests.romm
- sqlite3-to-mysql.tests.nixosTest
- sqlite3-to-mysql.tests.version

  :white_check_mark: 14 packages built:

- python313Packages.mysql-connector-python
- python313Packages.parse-crontab
- python313Packages.rq-scheduler
- python313Packages.strsimpy
- python313Packages.zipfile-inflate64
- python314Packages.mysql-connector-python
- python314Packages.parse-crontab
- python314Packages.rq-scheduler
- python314Packages.strsimpy
- python314Packages.zipfile-inflate64
- rahasher
- romm
- sqlit-tui
- sqlite3-to-mysql

---
### `aarch64-darwin`

  :white_check_mark: 2 tests built:

- sqlite3-to-mysql.tests.nixosTest
- sqlite3-to-mysql.tests.version

  :white_check_mark: 12 packages built:

- python313Packages.mysql-connector-python
- python313Packages.parse-crontab
- python313Packages.rq-scheduler
- python313Packages.strsimpy
- python313Packages.zipfile-inflate64
- python314Packages.mysql-connector-python
- python314Packages.parse-crontab
- python314Packages.rq-scheduler
- python314Packages.strsimpy
- python314Packages.zipfile-inflate64
- sqlit-tui
- sqlite3-to-mysql
