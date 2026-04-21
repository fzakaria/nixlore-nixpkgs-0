From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: fix cross runtime behavior
Date: Tue, 21 Apr 2026 18:24:48 +0000
Message-ID: <512114.c4290862678@nixpkgs.nixlore.dev>
In-Reply-To: <512114@nixpkgs.nixlore.dev>
References: <512114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512114#issuecomment-4290862678
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nicer to drop a patched version of that script

@cab404 wdym? Currently the derivation is the same as it ever was, the differences are only applied if building in cross. How else would you do it?
