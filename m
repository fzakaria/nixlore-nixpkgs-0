From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: allow hostName to be an FQDN
Date: Sat, 28 Feb 2026 14:28:58 +0000
Message-ID: <465155.c3977239799@nixpkgs.nixlore.dev>
In-Reply-To: <465155@nixpkgs.nixlore.dev>
References: <465155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465155#issuecomment-3977239799
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fqdn would throw

I understand why it's there, but I do question it throwing at all if we have a legit use-case for the case it's throwing for.

---

Anyways, added a few more potential reviewers. I feel like I haven't thought about this and the potential use-cases enough to make a reasonable call here anyways, sorry.
