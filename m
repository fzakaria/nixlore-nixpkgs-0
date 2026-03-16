From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtas: fix gcc15 build
Date: Mon, 16 Mar 2026 11:09:05 +0000
Message-ID: <500370.c4066887130@nixpkgs.nixlore.dev>
In-Reply-To: <500370@nixpkgs.nixlore.dev>
References: <500370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500370#issuecomment-4066887130
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchpatch2` is not documented in the nixpkgs manual...

https://github.com/user-attachments/assets/7e240e57-8e29-42b5-90af-45f78861672c

but `fetchpatch` is & i could make all the patches for this package use `fetchpatch` if that's desired
