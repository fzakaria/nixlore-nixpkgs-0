From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-copilot-app: 1.1.32 -> 1.6.2
Date: Tue, 24 Nov 2026 12:37:16 +0000
Message-ID: <592113.c7131692713@nixpkgs.nixlore.dev>
In-Reply-To: <592113@nixpkgs.nixlore.dev>
References: <592113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592113#issuecomment-7131692713
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now builds on x86_64-linux but when launching throws the cryptic error below, haven't researched much further.

```
Failed to list plugins
request cancelled
```

Also 1.5.0 (or later) is out, we should probably bump again in this PR?
