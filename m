From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tft-cli: init at 0.0.38
Date: Mon, 18 May 2026 22:21:56 +0000
Message-ID: <485993.r4314384987@nixpkgs.nixlore.dev>
In-Reply-To: <485993@nixpkgs.nixlore.dev>
References: <485993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485993#pullrequestreview-4314384987
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for te delay

- sadly i cannot test it further that just listing.
- Completion are bound to the current shell so we can have them installed easily.
- `make test` cannot be used as it requires `tmt` which isn't available on nixpkgs.

diff lgtm. Can you re-sign the commit?

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
