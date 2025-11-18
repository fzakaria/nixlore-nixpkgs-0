From: "alex-sever-h" <alex-sever-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kalk: Orca gets installed and permanently turned on
Date: Tue, 18 Nov 2025 12:22:12 +0000
Message-ID: <462864.c3547377699@nixpkgs.nixlore.dev>
In-Reply-To: <462864@nixpkgs.nixlore.dev>
References: <462864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462864#issuecomment-3547377699
X-GitHub-Login: alex-sever-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Orca is pulled by both gnome.nix and plasma6.nix, and I don't see what the problem is if it is installed.
However, it should be able to disable it through  KDE accessibility UI, where it is shown as disabled, yet I still hear voice.
