From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.elijah-potter.harper: pin architecture to linux-x64
Date: Fri, 12 Jun 2026 18:31:39 +0000
Message-ID: <496604.c4694151430@nixpkgs.nixlore.dev>
In-Reply-To: <496604@nixpkgs.nixlore.dev>
References: <496604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496604#issuecomment-4694151430
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is very dependent on `harper.version` consider adding this to `harper.passthru.tests`
