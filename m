From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdash: fix source hash
Date: Thu, 11 Jun 2026 08:28:28 +0000
Message-ID: <530639.c4678650794@nixpkgs.nixlore.dev>
In-Reply-To: <530639@nixpkgs.nixlore.dev>
References: <530639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530639#issuecomment-4678650794
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But let's at least fix it on 26.05 (merge this and then backport?).

Agreed.

> It would probably also make sense to inform upstream about this. In my experience, many upstream projects are not aware of the issues that come with deleting/moving tags.

Also agreed.

I will file a deletion PR shortly and merge this beforehand.
