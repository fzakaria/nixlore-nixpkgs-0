From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Sun, 03 Aug 2025 11:46:47 +0000
Message-ID: <429810.c3148367985@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3148367985
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Regressions due to text ≥ 2.1.2

(usually conflict between `Prelude` and `Data.Text` `show`)

- [ ] aeson-combinators
- [ ] glue-ekg
- [ ] adblock2privoxy
- [ ] flexible-numeric-parsers
- [ ] gitlib
- [ ] ~~handwriting~~

…
