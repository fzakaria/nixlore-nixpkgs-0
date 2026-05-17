From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDartApplication: Check if variable is defined
Date: Sun, 17 May 2026 11:08:01 +0000
Message-ID: <521216.c4470382244@nixpkgs.nixlore.dev>
In-Reply-To: <521216@nixpkgs.nixlore.dev>
References: <521216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521216#issuecomment-4470382244
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's there to check? `pubspecLockFilePath` is clearly not defined. The build doesn't require a `pubspec.lock` file either.
