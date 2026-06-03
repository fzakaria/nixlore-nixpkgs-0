From: "Samoonfire" <Samoonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-authenticator: application hangs when attempting to link proton account.
Date: Wed, 03 Jun 2026 13:10:42 +0000
Message-ID: <507072.c4612655229@nixpkgs.nixlore.dev>
In-Reply-To: <507072@nixpkgs.nixlore.dev>
References: <507072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507072#issuecomment-4612655229
X-GitHub-Login: Samoonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have this issue as of updating to 26.05.
Also the latest patch notes may fix it, so if we can get an updated package pushed?
```
Version 1.1.5
Fix WebKitGTK crash on Linux when trying to login or set a password lock
Update Tauri dependencies
```
Edit: I see there is already a PR open for this update:
proton-authenticator: 1.1.4 -> 1.1.5 #519406
