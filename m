From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-tools: enable structuredAttrs
Date: Wed, 04 Nov 2026 12:53:32 +0000
Message-ID: <583150.c6631112276@nixpkgs.nixlore.dev>
In-Reply-To: <583150@nixpkgs.nixlore.dev>
References: <583150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583150#issuecomment-6631112276
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there, thanks for the PR. Is it linked to your issue https://github.com/NixOS/nixpkgs/issues/583149?

Seems the issue is caused by the manual generation (from your diff) so I am surprised the nix build can fix this.
Could you maybe rebase to trigger a new CI try? There were GH issues a few hours ago.
