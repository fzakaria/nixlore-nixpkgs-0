From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcre2: remove withJitSealloc
Date: Fri, 07 Aug 2026 19:02:04 +0000
Message-ID: <548957.c5220971801@nixpkgs.nixlore.dev>
In-Reply-To: <548957@nixpkgs.nixlore.dev>
References: <548957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548957#issuecomment-5220971801
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please instead MemoryDenyWriteExecute = false; # pcre2 jit to make the knowledge explicit.

@mweinelt done.
