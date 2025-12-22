From: "Babbie" <Babbie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: unable to specify android sdk 36, always get 36.1
Date: Mon, 22 Dec 2025 11:07:26 +0000
Message-ID: <472561.c3681602449@nixpkgs.nixlore.dev>
In-Reply-To: <472561@nixpkgs.nixlore.dev>
References: <472561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472561#issuecomment-3681602449
X-GitHub-Login: Babbie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of Gradle I'm stuck with for my Flutter project complains if I try to use that suggestion:

```
Unsupported value: android-36.1. Format must be one of:
- android-31
- android-31-ext2
- android-T
- vendorName:addonName:31
```
