From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Thu, 18 Dec 2025 12:46:50 +0000
Message-ID: <469437.r3592778742@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#pullrequestreview-3592778742
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No known failures, aditionally I rebuilt some pnpm deps:
- `bash-language-server.pnpmDeps`
- `zenn-cli.pnpmDeps`
- `en-croissant.pnpmDeps`
- `it-tools.pnpmDeps`
- `modrinth-app-unwrapped.pnpmDeps`

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
