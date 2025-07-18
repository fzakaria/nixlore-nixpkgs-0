From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Fri, 18 Jul 2025 14:46:04 +0000
Message-ID: <425977.c3089735142@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3089735142
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I've got a log here for ya

[notice.log](https://github.com/user-attachments/files/21318559/notice.log)

It's compiled but it doesn't load past 0% on NixOs. That is a deeper issue but the issue that I mentioned here is fixed - it started and didn't crash, and is using all portable dependencies. Maybe its because it is calling other binaries via config torrc.txt file which don't use them? You can look at it closer (if you want)

https://ipfs.io/ipns/k51qzi5uqu5dldod6robuflgitvj276br0xye3adipm3kc0bh17hfiv1e0hnp4/AntiTor_linux_1.8.1.zip

You helped so much!
