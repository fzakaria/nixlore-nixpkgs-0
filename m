From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Tue, 20 Oct 2026 12:30:08 +0000
Message-ID: <532586.c6290871718@nixpkgs.nixlore.dev>
In-Reply-To: <532586@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#issuecomment-6290871718
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @sheeeng sure! ;)

I opted to update the package in a separate PR at https://github.com/NixOS/nixpkgs/pull/576301 since it already _is_ in nixpkgs. But I suppose we can merge those together if that's preferred.

This PR here is simply for the nixos module itself. @pjrm will hopefully accommodate for the commit changes requested.

Regarding "most recent available tag": I was under the impression that nixpkgs didn't want pre-releases. Hence why I took the [latest](https://github.com/we-promise/sure/releases/latest) (in this case `v0.7.5-hotfix.2`) release instead.
