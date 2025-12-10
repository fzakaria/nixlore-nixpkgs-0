From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freetube: Unable to read file: NotAllowedError: Failed to execute 'getFile' on 'FileSystemFileHandle': The request is not allowed by the user agent or the platform in the current context
Date: Wed, 10 Dec 2025 04:52:18 +0000
Message-ID: <469495.c3635376277@nixpkgs.nixlore.dev>
In-Reply-To: <469495@nixpkgs.nixlore.dev>
References: <469495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469495#issuecomment-3635376277
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron 34 has long been dropped. https://github.com/NixOS/nixpkgs/commit/e566c9968c0b84023b173da7ed6bcce02df90156
The package should probably be bumped to the latest unstable version.
