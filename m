From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgrc: init at 0.6.5
Date: Mon, 12 Jan 2026 02:01:51 +0000
Message-ID: <475839.c3736644274@nixpkgs.nixlore.dev>
In-Reply-To: <475839@nixpkgs.nixlore.dev>
References: <475839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475839#issuecomment-3736644274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is probably using argv[0] or something similar. Either we wrap it or patch the source code.
