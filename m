From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] todesk: 4.7.2.0 -> 4.9.8.1
Date: Fri, 06 Nov 2026 10:23:42 +0000
Message-ID: <563106.c6682633315@nixpkgs.nixlore.dev>
In-Reply-To: <563106@nixpkgs.nixlore.dev>
References: <563106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563106#issuecomment-6682633315
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please prioritize merging this update, as the old version has been disabled,thx.

Sorry, busy weeks.

Bumped to 4.9.8.1. Fixed incoming remote desktop; The ps command is required for the daemon to discover the Xauthority file. Tested outgoing session again; It is working fine.

> Yet I no longer use this program. But according to my last experience, you have to test carefully if it work. I mean show video if possible.
>
> Also, if interested, add you as maintainer.

Thanks for the invitation! I've added myself as a maintainer.

Outgoing:
https://github.com/user-attachments/assets/7d927aa5-a762-4e94-9746-15a8d32b435c

Incoming:
https://github.com/user-attachments/assets/e5076d79-5392-4f9b-9c83-818b8d063798
