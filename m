From: "TheTallestJJ" <TheTallestJJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: koboldcpp: fail to run since tkinter is built separatly
Date: Sun, 28 Sep 2025 13:33:51 +0000
Message-ID: <444062.c3343389641@nixpkgs.nixlore.dev>
In-Reply-To: <444062@nixpkgs.nixlore.dev>
References: <444062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444062#issuecomment-3343389641
X-GitHub-Login: TheTallestJJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the exact same behavior without the permission issues:
```
 ***
Welcome to KoboldCpp - Version 1.98.1
For command line arguments, please refer to --help
***
Auto Selected Default Backend (flag=0)

fish: Job 1, 'sudo koboldcpp' terminated by signal SIGSEGV (Address boundary error)
```
