From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.28.0 -> 0.29.1
Date: Wed, 24 Jun 2026 09:20:13 +0000
Message-ID: <534746.c4787737524@nixpkgs.nixlore.dev>
In-Reply-To: <534746@nixpkgs.nixlore.dev>
References: <534746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534746#issuecomment-4787737524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That go actually allows this nonsense is rather stupid 🙄 I cannot even run `go mod why` to find the path it is drawn in ....

```
headscale-0.29.1-go-modules> go: tailscale.com@v1.101.0-pre requires go >= 1.26.4 (running go 1.26.3; GOTOOLCHAIN=local)
```
