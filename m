From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yquake2: move icon to spec-compliant location and fix build with GCC 15
Date: Sat, 16 May 2026 11:56:53 +0000
Message-ID: <492744.r4303611361@nixpkgs.nixlore.dev>
In-Reply-To: <492744@nixpkgs.nixlore.dev>
References: <492744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492744#pullrequestreview-4303611361
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build was indeed broken and this fixes it. Diff LGTM.

It doesn't run successfully but from what I gather it's probably missing resources which I don't have.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
