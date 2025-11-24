From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documenso: init basic module
Date: Mon, 24 Nov 2025 15:26:50 +0000
Message-ID: <464588.c3571376587@nixpkgs.nixlore.dev>
In-Reply-To: <464588@nixpkgs.nixlore.dev>
References: <464588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464588#issuecomment-3571376587
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update isn't going to be fun. There's a dependency on skia-canvas, which is are node bindings for the rust bindings for part of the chromium rendering engine.
