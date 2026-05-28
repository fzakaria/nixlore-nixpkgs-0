From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wild-unwrapped: 0.8.0 -> 0.9.0
Date: Thu, 28 May 2026 02:13:30 +0000
Message-ID: <523514.c4560254754@nixpkgs.nixlore.dev>
In-Reply-To: <523514@nixpkgs.nixlore.dev>
References: <523514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523514#issuecomment-4560254754
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asking upstream, Darwin support for targeting MachO (native) is experimental. Targeting ELF (cross) is fine, as currently Wild can only target ELF reliably.
