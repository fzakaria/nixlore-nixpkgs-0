From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-websearch: init at 1.2.7
Date: Thu, 23 Apr 2026 16:25:18 +0000
Message-ID: <499687.rc3132253431@nixpkgs.nixlore.dev>
In-Reply-To: <499687.patch.b5bc87500557@nixpkgs.nixlore.dev>
References: <499687@nixpkgs.nixlore.dev> <499687.patch.b5bc87500557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499687#discussion_r3132253431
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-websearch/package.nix b/pkgs/by-name/op/open-websearch/package.nix

i think you could probably use `lib.platforms.all`
