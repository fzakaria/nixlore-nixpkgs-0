From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso: re-sign with stable identifier so macOS Accessibility persists across rebuilds
Date: Tue, 16 Jun 2026 20:16:05 +0000
Message-ID: <517790.c4723103711@nixpkgs.nixlore.dev>
In-Reply-To: <517790@nixpkgs.nixlore.dev>
References: <517790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517790#issuecomment-4723103711
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put this into a local patch with `darwin.sigtool` and got a successful build and re-prompt for permissions (I presume is expected behavior first time).

Will report back soon.
