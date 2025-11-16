From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Winboat: Fails to launch since electron update
Date: Sun, 16 Nov 2025 22:40:45 +0000
Message-ID: <461457.c3539436390@nixpkgs.nixlore.dev>
In-Reply-To: <461457@nixpkgs.nixlore.dev>
References: <461457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461457#issuecomment-3539436390
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
npm error `npm ci` can only install packages when your package.json and package-lock.json or npm-shrinkwrap.json are in sync. Please update your lock file with `npm install` before continuing.
npm error
npm error Missing: @electron/windows-sign@ from lock file
```
Very strange to me, because we didn't change anything...
