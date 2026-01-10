From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.26.1 -> 10.28.0
Date: Sat, 10 Jan 2026 15:33:47 +0000
Message-ID: <473587.c3733043113@nixpkgs.nixlore.dev>
In-Reply-To: <473587@nixpkgs.nixlore.dev>
References: <473587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473587#issuecomment-3733043113
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be good, no new failures. I also rebuild some pnpm deps, namely:
- `bash-language-server.pnpmDeps`
- `voicevox.pnpmDeps`
- `n8n.pnpmDeps`
- `dorion.pnpmDeps`
- `vtsls.pnpmDeps`
