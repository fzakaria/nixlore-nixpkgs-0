From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qui: init service
Date: Wed, 31 Dec 2025 09:13:05 +0000
Message-ID: <472934.c3701800843@nixpkgs.nixlore.dev>
In-Reply-To: <472934@nixpkgs.nixlore.dev>
References: <472934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472934#issuecomment-3701800843
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in the [comment thread](https://github.com/NixOS/nixpkgs/pull/472934/changes#r2655055507) the current state of the module is enough for the initial merge. Even though there are some rough edges when trying to run [external programs](https://github.com/autobrr/qui/blob/main/internal/api/handlers/EXTERNAL_PROGRAMS.md).

In a future PR we could look into improving support for the external programs functionality.
