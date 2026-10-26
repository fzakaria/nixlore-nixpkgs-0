From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcre: drop
Date: Mon, 26 Oct 2026 00:26:56 +0000
Message-ID: <578893.c6405511337@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893#issuecomment-6405511337
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran `regenerate-hackage-packages.sh` with `--fast` and committed just the relevant hunks that removed the pcre references.
