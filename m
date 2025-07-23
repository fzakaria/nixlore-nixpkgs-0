From: "sh4k095" <sh4k095@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pymatgen
Date: Wed, 23 Jul 2025 13:52:22 +0000
Message-ID: <427385.c3108712963@nixpkgs.nixlore.dev>
In-Reply-To: <427385@nixpkgs.nixlore.dev>
References: <427385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427385#issuecomment-3108712963
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is most likely a me-issue, then. Apologies for opening an issue.

Just to make sure, I will try to reproduce the issue in a development shell before closing this issue.

EDIT: It was indeed a PEBKAC. Pymatgen builds successfully inside a devshell. Closing the issue.
