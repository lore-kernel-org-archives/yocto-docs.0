Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11751.1797604352009189038
 for <docs@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 06:32:32 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=rE+rg1ye;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: jon.mason@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BD72F1476;
	Fri, 18 Dec 2026 06:32:28 -0800 (PST)
Received: from H24V3P4C17.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 53D3B3F628;
	Fri, 18 Dec 2026 06:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797604351; bh=s5hPCg2mp8VPrAmhL3ZujBlIsct7WPRIOYEDaWvg3sQ=;
	h=From:To:Cc:Subject:Date:From;
	b=rE+rg1yeE/VrVcjhym/wrlNzU4qBSKQikARJzf6WoBxiWx2UbpYVfJ8HQoZDai9yf
	 rQIv0FQfp6/axwCVNCAbKcDpl5ogVgMGqcrgJ+SLCqNBASzTwYZV4qP/46xx4lq+Ud
	 uXuyxJ8Bk3to/fnc7CTQxS8VokqoUuCZxwEV9jUs=
From: Jon Mason <jon.mason@arm.com>
To: docs@lists.yoctoproject.org
Cc: Quentin Schulz <quentin.schulz@cherry.de>
Subject: [PATCH 0/1] Document platform-specific boot architecture
Date: Fri, 18 Dec 2026 09:32:29 -0500
Message-ID: <20261218143230.1895-1-jon.mason@arm.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Fri, 18 Dec 2026 14:32:36 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10981
Content-Type: text/plain; charset="utf-8"

The March RFC proposed a fixed sequence of boot stages and new virtual
targets. This patch revises the documentation in response to the review:

https://patchwork.yoctoproject.org/project/docs/cover/20260331122924.5451=
6-1-jon.mason%40arm.com/

The page now describes boot-component roles and platform-dependent
handoffs instead of prescribing one sequence per architecture. It uses
the existing virtual/bootloader and EFI_PROVIDER settings rather than
proposing virtual/boot-firmware and virtual/boot-manager. The FVP Base
example shows how meta-arm selects TF-A's BL33 payload and dependencies
separately from the preferred provider. The page also clarifies Arm
execution states and secure versus measured boot.

The original draft was based on human-authored project and firmware
documentation. I used ChatGPT to revise it following the RFC review,
including the Rockchip boot flow Quentin described, where U-Boot SPL
loads TF-A, an optional OP-TEE OS payload, and U-Boot proper.

This documentation-only patch is based on the yocto-6.1.1 tag and also
applies cleanly to master (d97cfeaa55ed). The documentation built with
Sphinx -W, and make checks and sphinx-lint passed.

Jon Mason (1):
  ref-manual: document platform-specific boot architecture

 .../ref-manual/boot-architecture.rst          | 213 ++++++++++++++++++
 documentation/ref-manual/index.rst            |   1 +
 2 files changed, 214 insertions(+)
 create mode 100644 documentation/ref-manual/boot-architecture.rst

--=20
2.54.0 (Apple Git-157)

