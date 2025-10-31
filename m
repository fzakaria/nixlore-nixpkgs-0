From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stacer: fix cmake 4 build, modernize, move to by-name
Date: Fri, 31 Oct 2025 22:53:25 +0000
Message-ID: <454007.c3475129325@nixpkgs.nixlore.dev>
In-Reply-To: <454007@nixpkgs.nixlore.dev>
References: <454007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454007#issuecomment-3475129325
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  OpenType support missing for "Ubuntu", script 11
  OpenType support missing for "Ubuntu", script 18
  OpenType support missing for "Ubuntu", script 19
QObject::setParent: Cannot set parent, new parent is in a different thread
Segmentation fault         (core dumped) stacer
```
Geting a segfault when trying to cleanup files
