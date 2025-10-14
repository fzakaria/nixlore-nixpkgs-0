From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: allow spaces in pathsToLink
Date: Tue, 14 Oct 2025 12:08:31 +0000
Message-ID: <451871.c3401469447@nixpkgs.nixlore.dev>
In-Reply-To: <451871@nixpkgs.nixlore.dev>
References: <451871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451871#issuecomment-3401469447
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Related: #434815

it's also integral to fixing a lot of darwin things which don't properly link paths for programs like Application Support, VST Plugins and quite a few others
