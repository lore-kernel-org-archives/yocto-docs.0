Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19623.1797511247786254152
 for <docs@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 04:40:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=BEl8yjxm;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6033F1A1AF5
	for <docs@lists.yoctoproject.org>; Thu, 17 Dec 2026 12:40:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 365AF604ED;
	Thu, 17 Dec 2026 12:40:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2116C103C111F;
	Thu, 17 Dec 2026 13:40:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797511241; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4d3ARd2Vc8774Mfh1Jjy6qHlIcHbpoqNh4d4NFoiTPU=;
	b=BEl8yjxmC5SDmZi/Fq3tYm2arI64Sv2UTYwis91QdF1GP+xCB3q1yOiKfoU9KDIMy72AVI
	2bcGuL45waYROp6uHYhoFed3fDvWkrYvQ/QxLk++QP4XpM3h+qPKziPLMTYbBX0Qjoyf40
	7ltc6JvmSODlCH5pUKvC6Dk0yFkgi2Rhb6Vf+a/82RcNZwn2CEXEXsYKtLZ6MXeAojFhWo
	PzRN4/6WGbZOMRUkgzL3IIMAUd/Fb2EEZAP1EAV//JA0ngYhG3jh6jLXMsjnrtEMCkn4o+
	4ePJjD3tQqHJhU1suuQ20gYPbm5qqPU2nT1ikwAGBUkpxa/MCJ3wX5y3ZDE2gw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 13:40:40 +0100
Message-Id: <DNN0K05BP9F6.HD20Q8VMMU6R@bootlin.com>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <maxin.john@gmail.com>, <docs@lists.yoctoproject.org>
Subject: Re: [docs] [PATCH 0/4] ref-manual: drop documentation for classes
 removed from oe-core
References: <20261215210142.206160-1-maxin.john@gmail.com>
In-Reply-To: <20261215210142.206160-1-maxin.john@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 17 Dec 2026 12:40:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10974

On Tue Dec 15, 2026 at 10:01 PM CET, Maxin B. John via docs wrote:
> prserv, gzipnative and sdl classes no longer exist in oe-core.
> Drop their corresponding entries from the reference manual.
>
> The 5.1 release notes still reference the prserv class label.
> Point that reference at the PR service instead.

Nice cleanup, thanks! We really need some kind of scripts that detects this=
.

Applied to master-next.

Antonin
