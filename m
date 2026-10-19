From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: add patch for CVE-2025-46394
Date: Mon, 19 Oct 2026 23:15:58 +0000
Message-ID: <575361.c6279450433@nixpkgs.nixlore.dev>
In-Reply-To: <575361@nixpkgs.nixlore.dev>
References: <575361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575361#issuecomment-6279450433
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the change rebuilds all NixOS tests through `busybox-sandbox-shell`

It has been removed from the test closure so next time it can go to master. https://github.com/NixOS/nixpkgs/pull/553728
