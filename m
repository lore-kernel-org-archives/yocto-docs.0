Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.39736.1796228235091790441
 for <docs@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 08:17:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=p4+nhdUa;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AE511C01332;
	Wed,  2 Dec 2026 16:17:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A68F16075F;
	Wed,  2 Dec 2026 16:17:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 498DD11EA1C81;
	Wed, 02 Dec 2026 17:17:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796228232; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/+9F4ioTawP1nfP1h354Da+iVl8K2KWR2ICWRTC6eCw=;
	b=p4+nhdUa4Is15VLHaObYQgMYKKAy8haAbRNZxXIA3vMjCOe30h/LQfc22Z5TU2H9o5mKgC
	SrJUvOr+JmmgKWMm6+1vSW4t3fa3hC3q2AEM+m4xUyM3h8NlcxVdSnM+tQP/RMZ9RExJ1c
	PuTI/aZNHPK9NTOFbzeUruP9q+pr4aroa8LdYz+P3zD5r9z0/+r3JbNXeCbdGUWaER2url
	l+37GdeXJ/j1FTQX+KpQLEQcN70C/omqt23Uqvf6jTtMCvhyK2Cw90Qre+z9KeP1x5ybI9
	hlAslRgSbjgY2NST3l6zBg6k5XjFRcTCzivpagmV2tXqhxT1gGknOGoBhQQw5A==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 17:17:10 +0100
Message-Id: <DNADRLEVQMFQ.1MGDS1KHD7JF6@bootlin.com>
Subject: Re: [docs] [PATCH docs v2] docs: document the GPG_SIGN_SERIALIZE
 variable
Cc: <paul@pbarker.dev>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Adarsh Jagadish Kamini" <adarsh.jagadish.kamini@est.tech>,
 <docs@lists.yoctoproject.org>
References: <20261202130047.312119-1-adarsh.jagadish.kamini@est.tech>
In-Reply-To: <20261202130047.312119-1-adarsh.jagadish.kamini@est.tech>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 02 Dec 2026 16:17:25 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10907

Hi,

On Wed Dec 2, 2026 at 2:00 PM CET, Adarsh Jagadish Kamini wrote:
> OE-Core now serializes GnuPG signing by default. Document the opt-out
> and how to configure gpg-agent before using it.
>
> [YOCTO #16480]

Thanks, I'll just wait until [1] is reviewed before reviewing this patch.

[1]: https://lore.kernel.org/r/20261202125343.310035-1-adarsh.jagadish.kami=
ni@est.tech

Antonin
