From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Sat, 27 Sep 2025 13:51:52 +0000
Message-ID: <446033.c3341739118@nixpkgs.nixlore.dev>
In-Reply-To: <446033@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#issuecomment-3341739118
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i figured it out by overriding mkValueString in the format.
