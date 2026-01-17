From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.exllamav2: init at 0.3.2; python3Packages.exllamav3: init at 0.0.20
Date: Sat, 17 Jan 2026 21:15:39 +0000
Message-ID: <481121.r3674577567@nixpkgs.nixlore.dev>
In-Reply-To: <481121@nixpkgs.nixlore.dev>
References: <481121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481121#pullrequestreview-3674577567
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker is overriding `buildPythonPackage`'s `stdenv` the right move here? It's the first time I see it.
