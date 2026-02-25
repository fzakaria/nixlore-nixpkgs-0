From: "novahahn" <novahahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zapzap: crashes when autostarted
Date: Wed, 25 Feb 2026 16:17:25 +0000
Message-ID: <493772.c3960406654@nixpkgs.nixlore.dev>
In-Reply-To: <493772@nixpkgs.nixlore.dev>
References: <493772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493772#issuecomment-3960406654
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's broken again after an unrelated change (turning on autostart for KeepassXC). Maybe there's a race condition somewhere.
