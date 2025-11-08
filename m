From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfprint-2-tod1-broadcom: 5.12.018 -> 5.15.285-5.15.010.0; libfprint-2-tod1-broadcom-cv3plus: init at 6.3.299-6.3.040.0
Date: Sat, 08 Nov 2025 16:56:20 +0000
Message-ID: <457679.r3438479312@nixpkgs.nixlore.dev>
In-Reply-To: <457679@nixpkgs.nixlore.dev>
References: <457679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457679#pullrequestreview-3438479312
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code changes/updates looks good to me, thanks so much 🙂! Also I think it's a sensible choice to have the new driver in its own package.

@aionescu: Were you able to test the updated `libfprint-2-tod1-broadcom` driver, or only the `libfprint-2-tod1-broadcom-cv3plus`? If you were not able to test the original one, I can do so in a few days (I don't have the corresponding machine at hand right now).

Concerning maintainership: In general I think it's good to have multiple maintainers, if just for reachability reasons (I took way too long to reply here, sorry…). So feel free to add me. I don't really care much about the co-authorship, so just do as you see fit 🙂.

Reviewed-by: pitkling <pitkling@users.noreply.github.com>
