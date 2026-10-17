From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtpim: init at 6.12.0-beta1-unstable-2026-07-06
Date: Sat, 17 Oct 2026 18:37:33 +0000
Message-ID: <575347.c6238711423@nixpkgs.nixlore.dev>
In-Reply-To: <575347@nixpkgs.nixlore.dev>
References: <575347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575347#issuecomment-6238711423
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we wait […] at least for this to be actually necessary?

This can wait until paid Qt6 porting work starts reaching things that rely on qtpim. Or until you decide that you'd *really* like to get rid of `__internalKF5.kcalendarcore`, at which point I'll rush through some hacky Qt6 porting. Whichever comes first I guess. :)

(apologies for the triple-posting)
