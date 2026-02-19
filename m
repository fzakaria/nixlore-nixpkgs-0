From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [25.11] prisma_7, prisma-engines_7: init at 7.2.0
Date: Thu, 19 Feb 2026 15:18:53 +0000
Message-ID: <492116.c3927936841@nixpkgs.nixlore.dev>
In-Reply-To: <492116@nixpkgs.nixlore.dev>
References: <492116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492116#issuecomment-3927936841
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall this looks good to me -- in so far as it seems like a straightforward port of recent work done in `unstable`.

Note that there is a build failure for `pingvin-share.backend` - though I haven't checked to see if that is as a result of this change (cc @RatCornu)
