From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport staging-25.11] cups: 2.4.16 -> 2.4.19 (and finalAttrs, strictDeps, structuredAttrs)
Date: Wed, 06 May 2026 12:56:27 +0000
Message-ID: <517297.c4388211949@nixpkgs.nixlore.dev>
In-Reply-To: <517297@nixpkgs.nixlore.dev>
References: <517297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517297#issuecomment-4388211949
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes upstream look pretty minimal, at least in the release notes.  And the *attrs changes shouldn't be really problematic, at least if it still builds on Hydra which we'll see soon.
