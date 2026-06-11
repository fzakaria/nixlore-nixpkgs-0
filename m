From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emmet-language-server: migrate to pnpm_11, add test, refactor
Date: Thu, 11 Jun 2026 11:22:45 +0000
Message-ID: <530542.c4680002738@nixpkgs.nixlore.dev>
In-Reply-To: <530542@nixpkgs.nixlore.dev>
References: <530542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530542#issuecomment-4680002738
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs from aarch64-darwin:
```sh
emmet-language-server-pnpm-deps> (node:14387) Warning: File descriptor 46 opened in unmanaged mode twice
emmet-language-server-pnpm-deps> (node:14387) Warning: File descriptor 46 closed but not opened in unmanaged mode
```
