From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: 3.0.20 -> 4.0.2
Date: Fri, 05 Jun 2026 16:09:52 +0000
Message-ID: <527664.c4633389245@nixpkgs.nixlore.dev>
In-Reply-To: <527664@nixpkgs.nixlore.dev>
References: <527664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527664#issuecomment-4633389245
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backwards incompatible change that last I tried breaks lots of dependent packages, including bluez, that don't have compatibility yet.  Do you have a plan for this?
