From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: portfolio: All Securities list is invisible
Date: Sat, 26 Sep 2026 12:38:44 +0000
Message-ID: <567025.c5846335779@nixpkgs.nixlore.dev>
In-Reply-To: <567025@nixpkgs.nixlore.dev>
References: <567025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567025#issuecomment-5846335779
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Shawn8901 that this does not look like a packaging issue. This problem sounds very similar to [this case](https://forum.portfolio-performance.info/t/solved-statement-of-assets-empty/33723), where it was caused by the element having zero width. Resetting the affected view/column layout resolved the issue there, so you might try that here as well.
