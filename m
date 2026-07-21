From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grav: 1.7.53.2 -> 2.0.17
Date: Tue, 21 Jul 2026 20:41:29 +0000
Message-ID: <535398.c5038840351@nixpkgs.nixlore.dev>
In-Reply-To: <535398@nixpkgs.nixlore.dev>
References: <535398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535398#issuecomment-5038840351
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update is not backwards compatible so my thinking is to include 2.0.10 as a new package grav_2 and deprecate the old package. Users will have to follow the official instructions for how to upgrade their installations. I will do this when I upgrade my own installation, which will happen when I find the time.
