From: "fallenbagel" <fallenbagel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seerr: 3.5.0 -> 3.5.1
Date: Wed, 21 Oct 2026 16:51:13 +0000
Message-ID: <576914.c6321528125@nixpkgs.nixlore.dev>
In-Reply-To: <576914@nixpkgs.nixlore.dev>
References: <576914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576914#issuecomment-6321528125
X-GitHub-Login: fallenbagel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does it give the user? [seerr-team/seerr@v3.5.0...v3.5.1](https://github.com/seerr-team/seerr/compare/v3.5.0...v3.5.1) We don't use their Dockerfiles, and we provide our own nodejs.

Yup. Bumping seerr nixpkg will not fix the linked CVE. Have to bump nodejs nixpkg
