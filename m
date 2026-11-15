From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: sync the PR template and allow adapting the checkboxes
Date: Sun, 15 Nov 2026 12:52:48 +0000
Message-ID: <585559.c6894604203@nixpkgs.nixlore.dev>
In-Reply-To: <585559@nixpkgs.nixlore.dev>
References: <585559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585559#issuecomment-6894604203
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The AI/contribution boxes being declared optional here does make me a little uneasy though.
> 
> Yeah, we should make that one (edit: or _both_, indeed) required, also see [#582093 (comment)](https://github.com/NixOS/nixpkgs/pull/582093#issuecomment-6894523477).

While I don't believe the change incites to make them optional, I believe it would make sense to make it a CI check? The PR is red until these boxes are checked, IMO. That's the strongest form of requirement we have.
