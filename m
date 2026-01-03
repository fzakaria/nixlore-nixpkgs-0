From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] cups: 2.4.15 -> 2.4.16
Date: Sat, 03 Jan 2026 12:09:39 +0000
Message-ID: <468820.c3707012452@nixpkgs.nixlore.dev>
In-Reply-To: <468820@nixpkgs.nixlore.dev>
References: <468820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468820#issuecomment-3707012452
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtwebengine needs really lots of resources.  People tend to run out of RAM on "normal" machines.  (though this error doesn't look like typical out-of-resources error)
