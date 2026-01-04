From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: No Screen Capture Source
Date: Sun, 04 Jan 2026 03:54:49 +0000
Message-ID: <476699.c3707597066@nixpkgs.nixlore.dev>
In-Reply-To: <476699@nixpkgs.nixlore.dev>
References: <476699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476699#issuecomment-3707597066
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> screen capture doesn't work in _any_ application for me anymore

yes, it seem to be a general issue with `org.freedesktop.portal.ScreenCast` missing. i created a separate issue (https://github.com/NixOS/nixpkgs/issues/476776)

This seem to be a similar issue: https://github.com/NixOS/nixpkgs/issues/91218

> Try screen recording in OBS. The option won't be there.
