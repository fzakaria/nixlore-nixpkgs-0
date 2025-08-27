From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README.md: clarify maintainer removal
Date: Wed, 27 Aug 2025 18:11:16 +0000
Message-ID: <437434.rc2304930013@nixpkgs.nixlore.dev>
In-Reply-To: <437434.rc2304866222@nixpkgs.nixlore.dev>
References: <437434@nixpkgs.nixlore.dev> <437434.rc2304866222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437434#discussion_r2304930013
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -36,13 +36,13 @@ If you're adding yourself as a maintainer as part of another PR (in which you be
> [...]
>  
>  The inactivity measure is currently not strictly enforced.
>  We would typically look at it if we notice that the author hasn't reacted to package-related notifications for more than 3 months.
>  
> -Removing the maintainer happens by making a PR on the package, adding that person as a reviewer, and then waiting a week for a reaction.
> +Removing the maintainer happens by making a PR, adding that person as a reviewer, and then waiting a week for a reaction.
>  
>  The maintainer is welcome to come back at any time.

> This section could use an all-up rewrite.

While I agree with you, I'm currently not up for that. This will probably need a lot more discussion, more than I am currently willing to do on the topic ;)

I'll go with the new headline, I think that's an improvement and should be uncontroversial.

I think the "reacted" is fine, as far as the sentence starts with "We would typically". This is not a fixed rule. All of what is written here is rather vague, and I think that's a good thing. Because each case *is* different.
