From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: fix crashes with latest gtk
Date: Wed, 16 Sep 2026 07:02:23 +0000
Message-ID: <562818.r5219503386@nixpkgs.nixlore.dev>
In-Reply-To: <562818@nixpkgs.nixlore.dev>
References: <562818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562818#pullrequestreview-5219503386
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I haven't had the oppurtunity to test with this patch isolated, but I did test with the beta, which contains the fix as well. With it, new GTK 4 apps using TextViews no longer crash,

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
