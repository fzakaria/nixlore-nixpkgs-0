From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: don't use Xine unnecessarily
Date: Tue, 28 Oct 2025 19:19:07 +0000
Message-ID: <456457.c3458115136@nixpkgs.nixlore.dev>
In-Reply-To: <456457@nixpkgs.nixlore.dev>
References: <456457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456457#issuecomment-3458115136
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just gone all the way back to 7486ae8e7ccc256873982c60445f34dfa72382e9, when `quodlibet-xine` was first added, and I'm getting errors from quodlibet saying it can't create a GStreamer pipeline there.

Has this package _ever_ worked!?
