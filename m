From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.musl-*: Fix locale bugs
Date: Fri, 06 Mar 2026 17:27:04 +0000
Message-ID: <497199.c4013031135@nixpkgs.nixlore.dev>
In-Reply-To: <497199@nixpkgs.nixlore.dev>
References: <497199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497199#issuecomment-4013031135
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR description mentions CVE-2020-28928, but that one was already fixed in musl 1.2.2. The base version here is 1.2.5. Are both openwall patches for CVE-2025-26519?
