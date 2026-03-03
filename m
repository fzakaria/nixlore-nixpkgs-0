From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-prompt-bash: init at 0-unstable-2020-10-02
Date: Tue, 03 Mar 2026 11:51:17 +0000
Message-ID: <493318.c3990504628@nixpkgs.nixlore.dev>
In-Reply-To: <493318@nixpkgs.nixlore.dev>
References: <493318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493318#issuecomment-3990504628
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to work well with stylix anyway, because of the read only vars atop the file, and I think if I were gonna use this in my config I would literally just copy the lines from it, so closing

https://github.com/krashikiworks/pure-prompt-bash/blob/master/pure.bash#L11-L28
