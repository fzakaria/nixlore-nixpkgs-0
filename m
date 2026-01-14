From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland: remove git from buildInputs
Date: Wed, 14 Jan 2026 16:44:59 +0000
Message-ID: <480056.c3750486314@nixpkgs.nixlore.dev>
In-Reply-To: <480056@nixpkgs.nixlore.dev>
References: <480056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480056#issuecomment-3750486314
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I got confused with this warning:

```
overriding a builtin name `concatLists` is discouraged, rename it to avoid confusion [sema-primop-overridden]
```

Removed that removal commit too.
