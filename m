From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbutler-cli: init at 0.19.7
Date: Mon, 16 Mar 2026 21:19:58 +0000
Message-ID: <500438.c4070659112@nixpkgs.nixlore.dev>
In-Reply-To: <500438@nixpkgs.nixlore.dev>
References: <500438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500438#issuecomment-4070659112
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah shit nvm this is not ready yet, pushing does not work, I was just playing around with it and when I tried pushing it told me
```
❯ but push
Error: backend error: Run `cargo build -p gitbutler-git` to get the askpass binary at '/nix/store/ffa04i8zs26q3r0x3b09r86lgsbi0v0l-gitbutler-cli-0.18.8/bin/gitbutler-git-askpass'

Caused by:
    Run `cargo build -p gitbutler-git` to get the askpass binary at '/nix/store/ffa04i8zs26q3r0x3b09r86lgsbi0v0l-gitbutler-cli-0.18.8/bin/gitbutler-git-askpass'
```
