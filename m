From: "zoriya" <zoriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.ICU: avoid conflicts with the system libicucore
Date: Thu, 16 Apr 2026 12:40:34 +0000
Message-ID: <506470.c4260120956@nixpkgs.nixlore.dev>
In-Reply-To: <506470@nixpkgs.nixlore.dev>
References: <506470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506470#issuecomment-4260120956
X-GitHub-Login: zoriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebooting after updating nixpkgs to this pr fixed my issue, i guess some tools still used the old version of dotnet.
