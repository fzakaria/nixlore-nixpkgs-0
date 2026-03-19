From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: "systemmonitor" broken, psutil version mismatch
Date: Thu, 19 Mar 2026 12:45:34 +0000
Message-ID: <496133.c4089886037@nixpkgs.nixlore.dev>
In-Reply-To: <496133@nixpkgs.nixlore.dev>
References: <496133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496133#issuecomment-4089886037
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please add a test upstream that catches this

If by upstream you mean hass, if memory serves they are hostile to their project being packaged in nixpkgs at all and of late have been actively deprecating all methods for running hass other than their own OS. I doubt they would be sympathetic assuming this hasn't surfaced in hassOS.
