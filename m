From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: DynamicUser is unconditionally set to true even when a static user account is set
Date: Sun, 23 Aug 2026 08:01:44 +0000
Message-ID: <483840.c5384959193@nixpkgs.nixlore.dev>
In-Reply-To: <483840@nixpkgs.nixlore.dev>
References: <483840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483840#issuecomment-5384959193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dupe of #357604

And yeah, DynamicUser does not do much when the user exists other than maybe enabling other hardening things in addition to waht we already have.
