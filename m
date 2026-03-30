From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-facter-modules: NVIDIA driver incorrectly added to initrd modules, causing build failure
Date: Mon, 30 Mar 2026 16:21:12 +0000
Message-ID: <485579.c4156321044@nixpkgs.nixlore.dev>
In-Reply-To: <485579@nixpkgs.nixlore.dev>
References: <485579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485579#issuecomment-4156321044
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced on:

```
├───nixpkgs: github:nixos/nixpkgs/1073dad219cb244572b74da2b20c7fe39cb3fa9e?narHash=sha256-tFwzTI0DdDzovdE9%2BRas6CUss0yn8P9XV4Ja6RjA%2BnU%3D (2026-03-24 21:43:34)
```
