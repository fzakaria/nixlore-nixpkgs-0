From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Fri, 01 May 2026 04:28:42 +0000
Message-ID: <482821.c4357807560@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4357807560
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec I really appreciate you taking a look at this and drawing some attention.

@Zaczero I really appreciate your initial review when this wasn't getting any looks among many other things. If I had the clearance I would certainly help review and get things approved. I understand your frustration. We are in it together, you have support in your efforts, even when things are not moving as quickly as we would like.

**This change** *means a-lot* to me as it fixes a notable security issue for a very popular userspace application. An issue that in some environments would otherwise violate security guidelines, ie in this org users can use vscode but not if the installation method bypasses signature verification of installed extensions etc, and it is just something I like to have as piece of mind, which is why I developed this for my own use. I feel like this is a reasonable contribution to the security acceptance argument of nixos. 

**I really love** *and appreciate* all the time contributors that work on this repo give. Everyone is doing so much and putting so much out there that it IS hard to keep up with but that is a great problem to have; and I think that it's a problem we'll solve together.
