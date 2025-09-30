From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/switch: can't switch system using root account after #442756
Date: Tue, 30 Sep 2025 10:39:38 +0000
Message-ID: <447360.c3351289085@nixpkgs.nixlore.dev>
In-Reply-To: <447360@nixpkgs.nixlore.dev>
References: <447360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447360#issuecomment-3351289085
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like this only happens when sudo-ing in the remote machine with `--ask-sudo-password`?
> 
> [@jackrosenberg](https://github.com/jackrosenberg) encountered this issue as well, IIRC?

Yea, i've got this too, but also without `--ask-sudo-password`. Happy to provide logs or config if it helps.
