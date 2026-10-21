From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 21 Oct 2026 20:24:50 +0000
Message-ID: <445238.c6325762448@nixpkgs.nixlore.dev>
In-Reply-To: <445238@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#issuecomment-6325762448
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`__darwinAllowLocalNetworking = true;` should fix build on darwin.
