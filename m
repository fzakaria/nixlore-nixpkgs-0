From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Wed, 17 Dec 2025 19:07:51 +0000
Message-ID: <471712.c3666772187@nixpkgs.nixlore.dev>
In-Reply-To: <471712@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#issuecomment-3666772187
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think you accidentally included commits other than `librelane: init at 3.0.0.dev45` by maybe branching from anothers PR branch instead of clean master

All the commits are dependencies of librelane. I rebased onto them to be able to nix build librelane before all of them are upstream.

I converted this PR to a draft for now.
