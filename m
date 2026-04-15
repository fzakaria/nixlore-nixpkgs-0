From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.ICU: avoid conflicts with the system libicucore
Date: Wed, 15 Apr 2026 17:16:46 +0000
Message-ID: <506470.c4254047416@nixpkgs.nixlore.dev>
In-Reply-To: <506470@nixpkgs.nixlore.dev>
References: <506470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506470#issuecomment-4254047416
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not able to reproduce the `csharpier` issue on master. I am also able to use `dotnet run` with a local (mixed C# and F#) project. Rider works after the change as well.

Do you have a flake or repo reproducing the failure?
