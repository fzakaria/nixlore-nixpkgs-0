From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocb: init at 0.2
Date: Mon, 17 Nov 2025 14:53:57 +0000
Message-ID: <458144.c3542284953@nixpkgs.nixlore.dev>
In-Reply-To: <458144@nixpkgs.nixlore.dev>
References: <458144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458144#issuecomment-3542284953
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My initial comment still applies: you should remove the unneeded `minimalOCamlVersion` and the spurious dependencies (or you can make a 0.3 release and package that instead).
