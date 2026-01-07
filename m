From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: add missing support to udev rules
Date: Wed, 07 Jan 2026 23:46:53 +0000
Message-ID: <477438.r3637202949@nixpkgs.nixlore.dev>
In-Reply-To: <477438@nixpkgs.nixlore.dev>
References: <477438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477438#pullrequestreview-3637202949
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks promising! This did however tickle my memory and it turns out i have a stale branch trying to fix this as well 

https://github.com/NixOS/nixpkgs/compare/master...pbsds:nixpkgs:fix-librealsense-udev-1728773683

Yours seems much better than what i had when i stopped, but could you have a look at my branch and port over anything that may be missing here? I prefer your choice of libexec over my choice of opt
