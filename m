Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6946.1796811178514214321
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 02:12:58 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=RNxBrq61;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 8B579C08CA3
	for <docs@lists.yoctoproject.org>; Wed,  9 Dec 2026 10:13:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 702F1601DE
	for <docs@lists.yoctoproject.org>; Wed,  9 Dec 2026 10:12:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4AEA311ED07F5;
	Wed, 09 Dec 2026 11:12:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796811174; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3D9RzVuPgoLfb38IUtTqTAqhH5OdrwIRWSsB/Ganng0=;
	b=RNxBrq61zAO7koaHfqGtO84wSjcKBch9vKuG2iMNIXValwHP33af9S/pK85siWddIatZAO
	QOv2fiYCIQztKWXsrJR9QbZi9Kpwh7FVjaWYPi+FHOmBRpidKWUD4sXrZ/AoCsxlfmvzgh
	HhEnEmZKpijBdBdW3kIIsGAFoUQXxNZMXTR0dS3aR0nM9aBTrj0Bmq2cYpauPeaMhThCXe
	zLxg+ar7/4O5wHywKBLEorDVlBJJUwS7WCHSUpc+pEXlEUUvvZHci+go2tvq4VZ7lrVVCF
	3Z7Pbnml7fTfmTHwSStRuyQ2fJ5SkCqZzvexDPHb4fWWRRxjA0Y/9qBiqcTbkQ==
From: Antonin Godard <antonin.godard@bootlin.com>
To: docs@lists.yoctoproject.org,
	Antonin Godard <antonin.godard@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 0/3] Add a "Library Functions" section to the ref-manual
Date: Wed,  9 Dec 2026 11:11:23 +0100
Message-ID: <179681082448.72383.10122528649313390665.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261124-oe-utils-docs-v1-0-5fafbf6cb01c@bootlin.com>
References: <20261124-oe-utils-docs-v1-0-5fafbf6cb01c@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 10:13:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10929

Applied to master, thanks!

[1/3] conf.py: enable sphinx.ext.autodoc
      https://git.yoctoproject.org/yocto-docs/commit/?id=3D47fba4b77d5c
[2/3] ref-manual/terms.rst: add the Datastore definition
      https://git.yoctoproject.org/yocto-docs/commit/?id=3Da6d266929
[3/3] ref-manual: add a Library Functions section
      https://git.yoctoproject.org/yocto-docs/commit/?id=3De8adb4004629
