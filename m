From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Request: netbox-napalm-plugin 0.3.1 -> tbd
Date: Thu, 24 Jul 2025 19:53:29 +0000
Message-ID: <428143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428143
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

netbox-napalm-plugin

### Upstream version

tbd

### Nixpkgs version

0.3.1

### Changelog

_No response_

### Additional context

The plugin is not compatible with netbox 4.3.3 in unstable yet. Monitor https://github.com/netbox-community/netbox-napalm-plugin/issues/55 for further updates.

```
gunicorn[57798]: /nix/store/8a533cf2vqnw4gs27vmc92iypzyhyc5l-netbox-4.3.3/opt/netbox/netbox/netbox/settings.py:849: UserWarning: Unable to load plugin netbox_napalm_plugin: Plugin netbox_napalm_plugin requires NetBox maximum version 4.2.99 (current: 4.3.3).
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428143
