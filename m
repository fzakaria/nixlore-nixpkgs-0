From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tantivy-go: strip llvm sections to satisfy newer go linker
Date: Sat, 28 Nov 2026 17:46:27 +0000
Message-ID: <594545.c7243276261@nixpkgs.nixlore.dev>
In-Reply-To: <594545@nixpkgs.nixlore.dev>
References: <594545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594545#issuecomment-7243276261
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, we could. It is really just a TMP workaround, so I would be fine with anything. The check makes sure we do not forget to remove it afterwards.
