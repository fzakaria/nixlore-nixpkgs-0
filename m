From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eddie: use cacert bundle instead of vendored CA file
Date: Thu, 26 Nov 2026 16:58:02 +0000
Message-ID: <577169.c7198320423@nixpkgs.nixlore.dev>
In-Reply-To: <577169@nixpkgs.nixlore.dev>
References: <577169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577169#issuecomment-7198320423
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ file results/eddie-x86_64-linux/share/eddie-ui/cacert.pem
results/eddie-x86_64-linux/share/eddie-ui/cacert.pem: symbolic link to /nix/store/59xjwn1gim9ig7vq4fsad01rkmz31ry2-nss-cacert-3.131.1/etc/ssl/certs/ca-bundle.crt
```
