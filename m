From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: remove llfuse dependency; python313Packages.llfuse: drop
Date: Sat, 23 May 2026 19:24:32 +0000
Message-ID: <522185.c4526318519@nixpkgs.nixlore.dev>
In-Reply-To: <522185@nixpkgs.nixlore.dev>
References: <522185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522185#issuecomment-4526318519
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks `borg mount` for people on macOS.
