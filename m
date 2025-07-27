From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Sun, 27 Jul 2025 05:53:04 +0000
Message-ID: <428674.c3124031088@nixpkgs.nixlore.dev>
In-Reply-To: <428674@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#issuecomment-3124031088
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user does not need to setup an external database.  Opengist creates an SQLite database by default.  The configuration in the test is complete and will lead to a functional opengist server.
