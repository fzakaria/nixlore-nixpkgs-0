From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre has a Path Traversal Leading to Arbitrary File Write
Date: Sat, 28 Mar 2026 22:52:28 +0000
Message-ID: <500148.c4148960113@nixpkgs.nixlore.dev>
In-Reply-To: <500148@nixpkgs.nixlore.dev>
References: <500148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500148#issuecomment-4148960113
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed with version bump to fixed version in unstable, and manually backporting the fixes to stable-25.11
