From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Fri, 23 Oct 2026 16:52:03 +0000
Message-ID: <507097.rc4362069561@nixpkgs.nixlore.dev>
In-Reply-To: <507097.patch.d70e8bc28afa@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev> <507097.patch.d70e8bc28afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#discussion_r4362069561
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -414,6 +407,8 @@
>  - Swift has been upgraded to Swift 6.3.3 from Swift 5.10.1.
>    The Swift packaging has been rewritten.
>  
> +- Added `prometheus-podman-exporter` package and `prometheus.exporters.podman` service.

```suggestion
- Added the `prometheus-podman-exporter` package and an accompanying `prometheus.exporters.podman` service.
```
