From: "c6rg0" <c6rg0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy: 1.1.10 -> 1.1.12
Date: Fri, 24 Apr 2026 19:34:50 +0000
Message-ID: <513154.c4315767043@nixpkgs.nixlore.dev>
In-Reply-To: <513154@nixpkgs.nixlore.dev>
References: <513154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513154#issuecomment-4315767043
X-GitHub-Login: c6rg0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Patch file test
> I also used ventoy-web, and it worked as expected

```
$ sudo ./result/bin/ventoy -u /dev/sda
[sudo] password for gabriel: 

**********************************************
      Ventoy: 1.1.12  x86_64
      longpanda admin@ventoy.net
      https://www.ventoy.net
**********************************************

Upgrade operation is safe, all the data in the 1st partition (iso files and other) will be unchanged!

Update Ventoy  1.1.12 ===> 1.1.12   Continue? (y/n) y
esp partition processing ...

Update Ventoy on /dev/sda successfully finished.


  ~/git/nixpkgs on   update-ventoy *23 ❯
```
