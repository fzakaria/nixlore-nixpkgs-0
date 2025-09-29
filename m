From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdisplay: 3.4.1 -> 4.0.4
Date: Mon, 29 Sep 2025 07:00:04 +0000
Message-ID: <446971.c3345288041@nixpkgs.nixlore.dev>
In-Reply-To: <446971@nixpkgs.nixlore.dev>
References: <446971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446971#issuecomment-3345288041
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on `aarch64-darwin`
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A betterdisplay
/nix/store/2awys4myziqpf4dk9rij78bdn26fgvbl-betterdisplay-4.0.4
```
https://github.com/user-attachments/assets/e36e2f5f-b033-4015-9b39-321f0d57f3f5
