From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move cmake into nativeBuildInputs
Date: Fri, 14 Nov 2025 23:12:15 +0000
Message-ID: <461718.c3535005509@nixpkgs.nixlore.dev>
In-Reply-To: <461718@nixpkgs.nixlore.dev>
References: <461718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461718#issuecomment-3535005509
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kiranshila it's to help with cross-compilation. `cmake`, `pkg-config`, etc. are build-time dependencies so they should go in `nativeBuildInputs`

Ah, got it. I didn't read close enough. Thanks!
