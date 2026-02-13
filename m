From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: added schema to build-result
Date: Fri, 13 Feb 2026 02:44:04 +0000
Message-ID: <476453.c3894507287@nixpkgs.nixlore.dev>
In-Reply-To: <476453@nixpkgs.nixlore.dev>
References: <476453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476453#issuecomment-3894507287
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just copy the schema to an output instead? Looks like it's just generated in tree with the cargo xtask script

https://github.com/biomejs/biome/blob/%40biomejs/biome%402.3.15/packages/%40biomejs/biome/configuration_schema.json
