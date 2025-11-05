From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreoffice-{fresh,still}
Date: Wed, 05 Nov 2025 09:23:18 +0000
Message-ID: <458656.c3490114062@nixpkgs.nixlore.dev>
In-Reply-To: <458656@nixpkgs.nixlore.dev>
References: <458656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458656#issuecomment-3490114062
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably disable these layout tests for now; not sure what will be the catches about using the vendored font files (in the sense of what would need to be configured for that)
