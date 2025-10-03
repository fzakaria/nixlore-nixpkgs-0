From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Fri, 03 Oct 2025 11:37:13 +0000
Message-ID: <442904.c3365362653@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#issuecomment-3365362653
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://private-user-images.githubusercontent.com/86608952/496711739-733427b7-ff96-41f4-931e-6413b642e79c.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTk0ODk2NjgsIm5iZiI6MTc1OTQ4OTM2OCwicGF0aCI6Ii84NjYwODk1Mi80OTY3MTE3MzktNzMzNDI3YjctZmY5Ni00MWY0LTkzMWUtNjQxM2I2NDJlNzljLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTEwMDMlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUxMDAzVDExMDI0OFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWU1ZGQxNzFlNTJmMWQ0MmVlYTlkMTlmMGZhMDM1ZDg3NGU2ZDdhMDZkZjhiMTE4NTliYmJlODk3YTBhY2FkZjYmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.qLDWxwWa-tMb_F3WAkoBssLoJH3xOf3ijKwZ6MDbf1U
> Is it ok? On next dns setup screen, drop down menu show other options so I cannot confirm this is fine.
>
> Edit: Maybe it happened due to launch app without restart (or re-login?) after install app.

I reset my local configuration and tried again but wasn't able to replicate the issue; however, the drop-down entries took  ~1 second to load in my case:
https://github.com/user-attachments/assets/24859094-64b0-4348-9095-bf4506877dad

I'm not exactly sure if it maybe contacts a server to get a list of filter lists and that might take a bit?
