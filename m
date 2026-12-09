Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6947.1796811178837718448
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 02:12:59 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=CkQh0q3O;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id DAD9A1A19E4
	for <docs@lists.yoctoproject.org>; Wed,  9 Dec 2026 10:12:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B16F1601DE;
	Wed,  9 Dec 2026 10:12:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 685C811ED08C5;
	Wed, 09 Dec 2026 11:12:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796811176; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=otCNGhfQO2u7blK1N01fvqnhpcRnJJXi289tbaZ3OmU=;
	b=CkQh0q3OF9bqCwf5jigikFywJ05U9bQQZcZJDe/scpruZ9Gu+hKHXQ+Y0rCZSoW7Yv18gA
	W2dUzK53IP62Zg4JX4ttGcPsZWr8f9iLaVMqzNlGwMxysK7x75S51iVGQ1eT9QrLAQsvYJ
	PTL12wSRxjyJTH+//ZJCp7nDqvIky5U4FJhUMjs22MtnpwB1bM5TXqpZ/IKXeMnyAwnvE9
	kvQM3pf1supexRHFbosrPdjcnZsYlR4Kj8Zib+d3I9HEWCbtKe+oXHNgeMzdQzwR6O4Fhd
	P4z+vA9jvOayYsRdNmFZQcefqYWHRSPpanEM8mbXoqbuzUWPcvto23QuoZmZ9g==
From: Antonin Godard <antonin.godard@bootlin.com>
To: docs@lists.yoctoproject.org,
	chee.yang.lee@intel.com
Cc: Antonin Godard <antonin.godard@bootlin.com>
Subject: Re: [PATCH 1/2] migration-guide: add release notes for 6.0.5
Date: Wed,  9 Dec 2026 11:11:24 +0100
Message-ID: <179681082471.72383.15616659071986937430.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203062331.1046241-1-chee.yang.lee@intel.com>
References: <20261203062331.1046241-1-chee.yang.lee@intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 10:13:04 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10930

Applied to master, thanks!

[1/2] migration-guide: add release notes for 6.0.5
      https://git.yoctoproject.org/yocto-docs/commit/?id=3D51990f7f5d7c
[2/2] migration-guide: add release notes for 6.1.1
      https://git.yoctoproject.org/yocto-docs/commit/?id=3D4b719f8868b3
