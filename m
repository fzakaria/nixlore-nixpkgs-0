From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellModules.darcs: drop unused fgl
Date: Sat, 25 Jul 2026 07:13:00 +0000
Message-ID: <543351.c5077453605@nixpkgs.nixlore.dev>
In-Reply-To: <543351@nixpkgs.nixlore.dev>
References: <543351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543351#issuecomment-5077453605
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> *not* good

Readability can be subjective, but the performance hit—minor or not—isn’t. Regardless, this file needs to be consistent if you want to be able to argue on consistency grounds. I don’t care that much, I already changed it, but I do not like that it was offered to me as a choice when it wasn’t & the explanation wasn’t sufficient. I’m still confused about it so I’m giving my feedback.

> Unfortunately this doesn't scale for Nixpkgs.

I know. Giant monorepo, this web app… I wish it were better. Some projects/workflows do allow this even at scale, but right now this isn’t what Nixpkgs.
