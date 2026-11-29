From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] gdm: 51.0 -> 51.2
Date: Sun, 29 Nov 2026 16:56:03 +0000
Message-ID: <594809.r6103855952@nixpkgs.nixlore.dev>
In-Reply-To: <594809@nixpkgs.nixlore.dev>
References: <594809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594809#pullrequestreview-6103855952
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `gdm`, `gdm.tests`, and `nixosTests.gnome` build on `x86_64-linux`
- Verified functionality of password, fingerprint, and smartcard authentication on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
