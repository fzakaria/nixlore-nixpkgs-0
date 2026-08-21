From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: direct pre-signed download link
Date: Fri, 21 Aug 2026 14:48:44 +0000
Message-ID: <498820.c5371456247@nixpkgs.nixlore.dev>
In-Reply-To: <498820@nixpkgs.nixlore.dev>
References: <498820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498820#issuecomment-5371456247
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug was fixed today, I assume it will be fixed in version 35 of nextcloud.

Edit: Oh no, it is backported to 33 and 34! I will run tests soon to confirm if it works.

@provokateurin it would be cool if you could review it to backport
https://github.com/nextcloud/server/pull/63456
