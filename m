From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clice: init at 1.0.0
Date: Mon, 16 Nov 2026 18:36:17 +0000
Message-ID: <589075.c6925501137@nixpkgs.nixlore.dev>
In-Reply-To: <589075@nixpkgs.nixlore.dev>
References: <589075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589075#issuecomment-6925501137
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm then idk exactly what todo about this, but you could add xclang as a package, with said package being clang overrided with the xclang patches. Ideally we build from source in most cases.
