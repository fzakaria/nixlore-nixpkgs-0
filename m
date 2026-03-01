From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chronicler: init at 0.47.0
Date: Sun, 01 Mar 2026 22:58:21 +0000
Message-ID: <495625.c3981228603@nixpkgs.nixlore.dev>
In-Reply-To: <495625@nixpkgs.nixlore.dev>
References: <495625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495625#issuecomment-3981228603
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@enderfare Can you now squash all your commits into theses 3 (in order):
- `maintainers: add enderfare` (adding yourself within `maintainers/maintainers-list.nix)
- `licenses: init polyFormShield` (adding the license into `lib/licenses.nix`)
- `chronicler: init at 0.47.0` (adding the package)

This should make the CI pass!
