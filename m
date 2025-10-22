From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inja: 3.4.0 -> 3.5.0
Date: Wed, 22 Oct 2025 23:40:01 +0000
Message-ID: <453308.r3367849366@nixpkgs.nixlore.dev>
In-Reply-To: <453308@nixpkgs.nixlore.dev>
References: <453308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453308#pullrequestreview-3367849366
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
       >   No cmake_minimum_required command is present.  A line of code such as
       >
       >     cmake_minimum_required(VERSION 4.1)
       >
       >   should be added at the top of the file.  The version specified may be lower
       >   if you wish to support older CMake versions for this project.  For more
       >   information run "cmake --help-policy CMP0000".
```
