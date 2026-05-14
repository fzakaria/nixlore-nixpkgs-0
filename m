From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anytype : not deploy correctly on NixOS 25.11 (no menu entry, duplicate dock with whatsapp-electron)
Date: Thu, 14 May 2026 05:17:43 +0000
Message-ID: <518769.c4447786756@nixpkgs.nixlore.dev>
In-Reply-To: <518769@nixpkgs.nixlore.dev>
References: <518769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518769#issuecomment-4447786756
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch was not backported, though. We should backport. Nevertheless, is it actually fixed? I do not believe it will fix itself if it worked 2 weeks ago and does not now, as there were no changes to Anytype in the last 2 weeks that could cause it to fail now, IIRC. I would at least wait for confirmation after backporting.
