From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: use `installFonts` hook
Date: Tue, 19 May 2026 12:10:18 +0000
Message-ID: <521778.c4487571036@nixpkgs.nixlore.dev>
In-Reply-To: <521778@nixpkgs.nixlore.dev>
References: <521778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521778#issuecomment-4487571036
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ├── +++ result-remote/share
> │ │   --- result-local/share/fonts
> │ ├── +++ result-remote/share/fonts
> │ │ ├── file list
> │ │ │ @@ -1,2 +1 @@
> │ │ │ -TTF
> │ │ │ -woff2
> │ │ │ +truetype
> ```

If you dont mind, can I ask what tool you used to generate this?
