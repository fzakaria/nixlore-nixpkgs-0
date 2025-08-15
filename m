From: "alexrosette" <alexrosette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arashi: init at 25.08.3
Date: Fri, 15 Aug 2025 16:19:00 +0000
Message-ID: <433774.c3192071727@nixpkgs.nixlore.dev>
In-Reply-To: <433774@nixpkgs.nixlore.dev>
References: <433774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433774#issuecomment-3192071727
X-GitHub-Login: alexrosette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Please change the order of commits via interactive rebase.
>
> The first commit needs to be `maintainers: add ritascarlet` (also remove the `.` at the end of that subject line).
>
> The second commit needs to be `arashi: init at 25.08.3`.
>
> Format each commit properly with `treefmt` already, there should not be a third commit.
>
> The reason is that commits need to be atomic, valid changes. Right now the first commit refers to `ritascarlet`, which doesn't exist at that time.

@wolfgangwalther, I changed the order of commits and removed the dot. Please check<3
