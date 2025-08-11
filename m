From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feyngame: init at 3.0.0
Date: Mon, 11 Aug 2025 22:52:00 +0000
Message-ID: <432696.c3177120908@nixpkgs.nixlore.dev>
In-Reply-To: <432696@nixpkgs.nixlore.dev>
References: <432696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432696#issuecomment-3177120908
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm trying to enable `strictDeps = true;` for this, but it looks like some font features and theming are not working. Not sure why.
>
> I added `strictDeps = true;`. It works on my machine. What font features and theming were you referring to?

Without `strictDeps = true;`:

https://github.com/user-attachments/assets/2a2539d2-01e0-44e3-b476-74f94d4e23e5

With `strictDeps = true;`:

https://github.com/user-attachments/assets/aa3efae9-1746-4f61-89ca-6bceb35a79ff
