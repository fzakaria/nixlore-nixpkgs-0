From: "talal" <talal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Tue, 09 Jun 2026 13:53:29 +0000
Message-ID: <526191.c4660476098@nixpkgs.nixlore.dev>
In-Reply-To: <526191@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#issuecomment-4660476098
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've started a nixpkgs-review-gha to check if things are building on Darwin and linux.

Losange is only available for Linux and I also set the `platforms = lib.platforms.linux;`.
