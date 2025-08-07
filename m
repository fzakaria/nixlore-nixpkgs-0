From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Thu, 07 Aug 2025 23:44:18 +0000
Message-ID: <429972.c3166145836@nixpkgs.nixlore.dev>
In-Reply-To: <429972@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#issuecomment-3166145836
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm really excited for this. Anything you need testing-wise, @nikstur?

Awesome! Any of the normal systemd testing would be appreciated. I ran the lvm2-vdo tests already.

Probably makes sense to cherry-pick the changes onto master to not have to rebuild everything.
