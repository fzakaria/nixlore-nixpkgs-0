From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.26.1 -> 10.28.0
Date: Fri, 09 Jan 2026 23:16:20 +0000
Message-ID: <473587.c3730936575@nixpkgs.nixlore.dev>
In-Reply-To: <473587@nixpkgs.nixlore.dev>
References: <473587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473587#issuecomment-3730936575
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was trying to fix voicevox with the diff below, but now I am getting a completely new error :O

Hopefully its fixed in the next release: https://github.com/pnpm/pnpm/releases/tag/v10.28.0

> Do not add a symlink to the project into the store's project registry if the store is in a subdirectory of the project https://github.com/pnpm/pnpm/issues/10411.

Edit: seems like it's not fixed :(
