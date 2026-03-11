From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghostty affected by arbitrary command execution via control characters in paste and drag-and-drop operations
Date: Wed, 11 Mar 2026 15:23:09 +0000
Message-ID: <498828.c4039998894@nixpkgs.nixlore.dev>
In-Reply-To: <498828@nixpkgs.nixlore.dev>
References: <498828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498828#issuecomment-4039998894
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Already fixed in unstable - it would be a good idea to backport to 25.11 though

Which needs to be manual, I guess because of the recent Zig hook changes.
