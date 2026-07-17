From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc: Simplify build system hack to generate "VERSION" macro
Date: Fri, 17 Jul 2026 13:41:24 +0000
Message-ID: <539260.c5003879406@nixpkgs.nixlore.dev>
In-Reply-To: <539260@nixpkgs.nixlore.dev>
References: <539260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539260#issuecomment-5003879406
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ./result/bin/rc -c 'echo $version'
1.7.4+2bab312ea11cb77d2654a731357842971c0b5d18
```

I think it works.
