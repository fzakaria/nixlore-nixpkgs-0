From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krb5: 1.22.1 -> 1.22.2
Date: Wed, 03 Jun 2026 20:32:57 +0000
Message-ID: <526827.c4616470564@nixpkgs.nixlore.dev>
In-Reply-To: <526827@nixpkgs.nixlore.dev>
References: <526827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526827#issuecomment-4616470564
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may also want to include the fix for CVE-2026-40356 and CVE-2026-40355:

 - https://github.com/krb5/krb5/commit/acea6182e46fff3d1d64a3172cdff307b07ca441
