From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: use `installFonts` hook
Date: Tue, 19 May 2026 08:27:49 +0000
Message-ID: <521778.c4485843907@nixpkgs.nixlore.dev>
In-Reply-To: <521778@nixpkgs.nixlore.dev>
References: <521778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521778#issuecomment-4485843907
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1,2 +1 @@
│ │ │ -TTF
│ │ │ -woff2
│ │ │ +truetype
```
