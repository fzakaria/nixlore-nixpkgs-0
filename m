From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idea: Split moreutils into separate packages
Date: Thu, 11 Dec 2025 22:46:12 +0000
Message-ID: <469882.c3644104704@nixpkgs.nixlore.dev>
In-Reply-To: <469882@nixpkgs.nixlore.dev>
References: <469882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469882#issuecomment-3644104704
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you really want to split it, it should be one package with multiple outputs, not multiple packages. and ensure to install all outputs by default.
