From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-state-metrics: 2.16.0 -> 2.17.0
Date: Fri, 05 Sep 2025 19:47:36 +0000
Message-ID: <439251.c3259564645@nixpkgs.nixlore.dev>
In-Reply-To: <439251@nixpkgs.nixlore.dev>
References: <439251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439251#issuecomment-3259564645
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.

```
/nix/store/jradf6dqpjbsd2vspxy0dzw3y4yffipb-kube-state-metrics-2.17.0/bin/kube-state-metrics --help
kube-state-metrics is a simple service that listens to the Kubernetes API server and generates metrics about the state of the objects.

Usage:
  kube-state-metrics [flags]
  kube-state-metrics [command]
...
```
@NixOS/nixpkgs-merge-bot merge
