From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] racket{,-minimal}: fix update script, 9.0 -> 9.1, remove obsolete patch
Date: Wed, 11 Mar 2026 03:09:44 +0000
Message-ID: <496512.c4035900233@nixpkgs.nixlore.dev>
In-Reply-To: <496512@nixpkgs.nixlore.dev>
References: <496512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496512#issuecomment-4035900233
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the upstream always resign the code on macOS now, making `force-remove-codesign-then-add.patch` obsolete.
