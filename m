From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_anki_25.09.4_=E2=86=92_26.09.3?=
Date: Fri, 06 Nov 2026 07:44:57 +0000
Message-ID: <580301.c6679911038@nixpkgs.nixlore.dev>
In-Reply-To: <580301@nixpkgs.nixlore.dev>
References: <580301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580301#issuecomment-6679911038
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of [GHSA-j9v5-m549-cg6c](https://github.com/ankitects/anki/security/advisories/GHSA-j9v5-m549-cg6c) and [GHSA-gfvm-4968-jp9m](https://github.com/ankitects/anki/security/advisories/GHSA-gfvm-4968-jp9m) `26.09.3` is now also vulnerable :(

Hopefully `26.09.4` from #583606 will be merged soon.
