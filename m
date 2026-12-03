From: "spwhitton" <spwhitton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgccjit: Teach the embedded driver where binutils and libc are
Date: Thu, 03 Dec 2026 11:01:37 +0000
Message-ID: <584104.c7376108808@nixpkgs.nixlore.dev>
In-Reply-To: <584104@nixpkgs.nixlore.dev>
References: <584104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584104#issuecomment-7376108808
X-GitHub-Login: spwhitton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to note that a few weeks ago my local Nix admins installed this patch in our organisation, and everything works correctly; we deploy Emacs with Nix to a fairly sizeable number of users and native compilation hasn't broken for any of them.
