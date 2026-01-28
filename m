From: "zacharyarnaise" <zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: add support for auto-login
Date: Wed, 28 Jan 2026 18:17:40 +0000
Message-ID: <473013.c3813016986@nixpkgs.nixlore.dev>
In-Reply-To: <473013@nixpkgs.nixlore.dev>
References: <473013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473013#issuecomment-3813016986
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Defelo  I'm sure you already tested this manually, but would it be possible to extend the NixOS test to also cover the auto login case (at least for one of the x11/wayland scenarios)? Not a blocker, but at first glance it doesn't seem to be too complicated, and I would feel more confident merging this.

Ha good point, I added a test using X11.
