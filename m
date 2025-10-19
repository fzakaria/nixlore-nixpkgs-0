From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.correctionlib: reduce churn on compiler updates
Date: Sun, 19 Oct 2025 20:22:14 +0000
Message-ID: <451855.c3419930991@nixpkgs.nixlore.dev>
In-Reply-To: <451855@nixpkgs.nixlore.dev>
References: <451855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451855#issuecomment-3419930991
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should drop Werror to reduce churn on compiler updates https://github.com/search?q=repo%3Acms-nanoAOD%2Fcorrectionlib%20werror&type=code
> 
> Also the wall wextra and wpedenatic should be removed as they probably spam the log with warnings.

@SuperSandro2000 done!
