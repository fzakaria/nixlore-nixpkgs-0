From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure, darwin: gtk3
Date: Thu, 09 Oct 2025 01:05:13 +0000
Message-ID: <450132.c3383697153@nixpkgs.nixlore.dev>
In-Reply-To: <450132@nixpkgs.nixlore.dev>
References: <450132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450132#issuecomment-3383697153
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/jbqp2jr3xm7g98fgphnrqfbnaxams2hq-gtk+3-3.24.49.drv
error: Cannot build '/nix/store/c37f0gkbxa7j2d7xwc2dzsp7b3c7ympa-libcanberra-0.30.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bcg5phgdzrr6cpdgsdcx6wfs6kfvv5hs-libcanberra-0.30
         /nix/store/dch9agh94g4ykbxz7h80yz05l2dksn4m-libcanberra-0.30-dev
error: Cannot build '/nix/store/p4qffkzghf4s9ah99r70nlnjn5v8531p-thunderbird-140.3.0esr.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a6hwnqmarsylny22fzslrzq75rjbjjvs-thunderbird-140.3.0esr
```
