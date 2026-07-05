From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Sun, 05 Jul 2026 22:48:14 +0000
Message-ID: <522703.c4887859015@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4887859015
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird There is currently a discussion on Matrix `#staging:nixos.org`.

It's broken on staging-next following an update of SQLite from 3.51.2 to 3.53.1.

EDIT:
Uploading diff from Matrix so it's easier:
https://github.com/user-attachments/assets/ecf3e32b-f031-47fd-bee1-ab1f403a7c30

Credits to `@K900` for the screenshot
