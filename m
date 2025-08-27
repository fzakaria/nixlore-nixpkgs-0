From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spidermonkey_91: drop
Date: Wed, 27 Aug 2025 12:08:37 +0000
Message-ID: <437382.c3227934088@nixpkgs.nixlore.dev>
In-Reply-To: <437382@nixpkgs.nixlore.dev>
References: <437382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437382#issuecomment-3227934088
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Restarted the tests since [4acde72](https://github.com/NixOS/nixpkgs/commit/4acde7282a63863a21f297da0f0db4c643deac58) is now in staging. The new failure:
> https://private-user-images.githubusercontent.com/20080233/482586452-6b253333-3b34-4a72-8312-ededfe0eb5ab.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTYyOTY4MDAsIm5iZiI6MTc1NjI5NjUwMCwicGF0aCI6Ii8yMDA4MDIzMy80ODI1ODY0NTItNmIyNTMzMzMtM2IzNC00YTcyLTgzMTItZWRlZGZlMGViNWFiLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA4MjclMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwODI3VDEyMDgyMFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPThkZDQzN2Y2ODEwOTdjNmE0NGYzNTlkNTI0NTAyMzA5MTJhY2I4ZjE2MmRhMmRjMDM2ZGM3M2YyNGRkMzRhN2YmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.3qUjf0x4yV_fSP7XMp-kRX-gQvO3sqLGFxFACA9h_dE
>
> (As one of the maintainers of this package, I won't mind keeping `meta.broken` untouched if nobody actually needs this on darwin 🤷)

yeah, that was a typo on my end, whoops. Fixed.
