From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubiswitch: init at 0.18
Date: Thu, 09 Apr 2026 11:24:05 +0000
Message-ID: <500994.c4213761497@nixpkgs.nixlore.dev>
In-Reply-To: <500994@nixpkgs.nixlore.dev>
References: <500994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500994#issuecomment-4213761497
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most recent force-push includes this change.

```diff
- cp -R *.app "$out/Applications"
+ cp -R yubiswitch.app "$out/Applications"
```
