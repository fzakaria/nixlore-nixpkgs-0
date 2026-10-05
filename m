From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zammad: 7.1.3 -> 7.2.2
Date: Mon, 05 Oct 2026 15:01:58 +0000
Message-ID: <568263.c5997131086@nixpkgs.nixlore.dev>
In-Reply-To: <568263@nixpkgs.nixlore.dev>
References: <568263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568263#issuecomment-5997131086
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000:
> then, remove elasticsearch support for now to allow people to fix the CVE? 😅

@teutat3s:
> It's not even supported by the zammad NixOS module yet AFAIK...

If we do merge this PR now then, shall we make users aware via an module assertion, …?
