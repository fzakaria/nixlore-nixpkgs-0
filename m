From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terminal-notifier: replace binary fetch with build
Date: Tue, 09 Jun 2026 04:12:01 +0000
Message-ID: <529756.c4656019455@nixpkgs.nixlore.dev>
In-Reply-To: <529756@nixpkgs.nixlore.dev>
References: <529756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529756#issuecomment-4656019455
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, the moonraker fail is due to python dbus not building on darwin, not anything having to do with this PR

[log.txt](https://github.com/user-attachments/files/28738287/log.txt)
