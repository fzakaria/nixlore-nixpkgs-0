From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidequest: 0.10.42 -> 1.4.1
Date: Sun, 18 Oct 2026 11:52:15 +0000
Message-ID: <572550.c6249584055@nixpkgs.nixlore.dev>
In-Reply-To: <572550@nixpkgs.nixlore.dev>
References: <572550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572550#issuecomment-6249584055
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, they are using `Electron v41.7.0` as extracted from the binary via `strings`, but that's EOL as well (though it's pretty recent).

The upstream repo is, AFAICT, not being updated with code changes anymore.
