From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sbcl on darwin
Date: Tue, 28 Oct 2025 10:24:56 +0000
Message-ID: <456347.c3455717654@nixpkgs.nixlore.dev>
In-Reply-To: <456347@nixpkgs.nixlore.dev>
References: <456347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456347#issuecomment-3455717654
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Just for the record you said you can reproduce this build failure on your machine with `nix build .#sbcl`? I can't repro this locally :{~ oh nm this is an old bug report. Fix is already in staging. 👍
