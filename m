From: "mfocko" <mfocko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tft-cli: init at 0.0.38
Date: Tue, 19 May 2026 07:43:02 +0000
Message-ID: <485993.c4485514908@nixpkgs.nixlore.dev>
In-Reply-To: <485993@nixpkgs.nixlore.dev>
References: <485993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485993#issuecomment-4485514908
X-GitHub-Login: mfocko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for te delay

no problem :)

> * sadly i cannot test it further that just listing.

ya… it's a bit specific tool 😁 I've been using it from local derivation in home manager for some time and it works quite nice

> * Completion are bound to the current shell so we can have them installed easily.

What would you propose here? It's my first package, not sure how to proceed 👀 

> * `make test` cannot be used as it requires `tmt` which isn't available on nixpkgs.

yup… they use the Testing Farm itself for testing AFAIK

> diff lgtm. Can you re-sign the commit?

✅
