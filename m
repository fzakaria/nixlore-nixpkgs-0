From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld-wrapper.sh: Fix the fix for #454199 & add a fast path to symlink resolution
Date: Thu, 22 Oct 2026 13:24:24 +0000
Message-ID: <566486.c6341867017@nixpkgs.nixlore.dev>
In-Reply-To: <566486@nixpkgs.nixlore.dev>
References: <566486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566486#issuecomment-6341867017
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, https://github.com/NixOS/nixpkgs/pull/472652 has been in for a long time, and is part of the current stable release, so no urgency to do any reverts there. I can push a revert for this one later, and then @spwhitton  can start with a fresh PR.
