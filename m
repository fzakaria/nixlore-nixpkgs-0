From: "elzorrorebelde" <elzorrorebelde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: `zopen` does not exist
Date: Thu, 02 Jul 2026 14:24:28 +0000
Message-ID: <537131.c4866804003@nixpkgs.nixlore.dev>
In-Reply-To: <537131@nixpkgs.nixlore.dev>
References: <537131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537131#issuecomment-4866804003
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what did this use to do? I just merged [#535954](https://github.com/NixOS/nixpkgs/pull/535954) but I never used zopen

It apparently is used by Zoom to open things --specially when doing SSO login--, but I'm not really sure either because in the Zoom package it is a binary file.
