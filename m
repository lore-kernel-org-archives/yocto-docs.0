Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.39709.1796228178646524156
 for <docs@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 08:16:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=Etjl/EiL;
 dkim=pass header.i=@messagingengine.com header.s=fm3 header.b=Dc5b8wGv;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.156, mailfrom: paul@pbarker.dev)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D24747A01C5
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 11:16:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 11:16:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796228177;
	 x=1796314577; bh=eUYnCfco6DgHXCsxaBOm+Ld/do2XiGUBaK8X7nnwcEM=; b=
	Etjl/EiLQaKp/rm2McIeukjPdFBBeiYnZtDeYmdNTUbOYExtKrqt64eOkm2hJ8Z7
	OgRaWAOOUWY6ZcBpMaiVDTSJTs7x7EDuFch1d5RUw/pFho+jLSHYGk8aVAEmdRJz
	a7La3gtgnFjkMSOa4/4/N4RaqpqpOYRtyLdeWlVNkfS9eKGNExvY4+gjjevdykFR
	FQmiqW7D/HL+Iwf1ynM1vcMKJ+TBUJgJAui9eC07tEhV4ilNX9MpLS/4rMDhGtsI
	W6mP9iRoEdPdaADaBReRwOECqGTFoa8FCd4JDJT/Z5fbEDclRWP+ptKkq7E6EK/5
	cy7IYSgEZTnVc3gwfqPifQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796228177; x=1796314577; bh=e
	UYnCfco6DgHXCsxaBOm+Ld/do2XiGUBaK8X7nnwcEM=; b=Dc5b8wGvivtJAKkct
	LjC9Q9q1kE1maUgXHinbKWUw+twL+us65SSn8gmFyoJGwnvndDa2yABAoUdPb+Es
	Yzr54E7Yv7hEABO7fVH7kpvSpzkk7Xshrx1551QMn/6H80rE5daaVa17rmBiySLj
	UKT0cZyn44hzFgjnIzquF0iXAt06MQylznNT5ycZFPJGESFUMvsyrNB2RaUpiogB
	2fFMVCqMSR7uWmMmq6lf1T9usfU4exDrDisfaIizv3igsFl4PhpwNkEScx47WFv+
	YIX8Sgdp95FhVLJB89o7T7/eGx3xQjMt8z2LKqsl5NxEMDXhXf113EGOhviWqOeo
	kLQQg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796228177; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PGRvY3NAbGlzdHMueW9jdG9wcm9qZWN0Lm9yZz4=;
	s=fm2:rsa-sha256:Sii+wxeMw5DClM6w0zTspPxTFBtrLZ9rY0WCuWNLFDDH3Rm
	LenOInuhe8Apmkw7BUrkGnkTU4oaRx5ea6pyt7m2MiskxKRIPQJRngSpAfPanxFE
	UYtkmc41ws97aCHo6UULAUE/deKrFWmDvsKj4Pb+wxvtfSQC0VVxFXYVARwX+Umq
	vfhtzs8mISImRb6ykusfVafehseCJB1F4jTWwrUYhIrK7pWfnx64HnsIJ9KwlS9Q
	jY/cyZcqOuRtZ4qXyxP2tImjOQTeh4vGIv4MQGi1NMb/8CsbhDGzSZI2rRaJYIPn
	O3263HHVsdCTC8mp0DuCAf2FpWaOd3i83jqCboA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7flQNWAdxTvDreDYl439KuFH4Y79aztDQfSLGuDhE1c=:fFRxlbiZv7Tkjq0p3e1xylEO8SEYUt1UQ4gJeduyzMQ=;
X-ME-Sender: <xms:UUQQa-IyctJR9IjCqxuqfqOjM3ijT0HZ5zSL_eO7HYk8i3sBLL7S-g>
    <xme:UUQQa8JVQvHsaaYff3J1zeh-AvLGURelyz7zKrkAG2DQVfbETS1rOHd5_d38fQ4RS
    DCNi5AjzijpMmTgqIoDn8zBlESFV7mZfwwBZrDtU96E-smxXFyjRiIa>
X-ME-Received: <xmr:UUQQa8XFa9GJ9liUkqCm1hS5cUUldGHFH4xxHeTzA0OU_dASLtaHbIWz1A61i4iG9U11hDzVrOIRv0r1hu9Cr58CxOM4>
X-ME-Proxy-Cause: dmFkZTEUx1B++8FcQ5bBFQHduNoZtDaB3htxYfvQXbaNJoDIURvMWKNlI3MfnqcTVsZRKB
    0TaKVxTrQZ4w4r2hGeJmNGzqwfXmszl+Ql7mdlU8fCxeNbz8XqqNE1wRg8Xpgw+3j8oJZH
    ILlhzf5nP03X7iSS5MJEc6er154Lc2bo3mA0pO/c4aLaxnn3/U+h8M+Uf2F4xnow0e1mgc
    yKH/pIzA6ZlbHAFSxSjLyAo43+lDAl2PgPlTU3enKlhISUvWOBeKkxwYzPRgoJMfSKycY4
    i//BuiQ0uufk6nu0ldQKDRn9CEY6buBE7hJUMaUp8A8lBLnnz1Hp6JxAkM6bT7I2flKhDY
    9XZcN6dVCDqdfPkYuSBaT8+vKWSzeWmZRox3B+NrZZV8HVdshB0Jb+qQYGaoOgrC0Qjp2A
    H13Aa79d9Sy4npm7GlsE7Apjq3qpXaPSNTRx6eamDmMEHKnE+auHlHSms5C8YP8ceEMWJP
    c06z1YYbg+GVJII7tBz5VZKzE4TNkLIbRjYcCyHnd7jvcszoP66mNQ6ifnvVsNM2riKdCh
    E2cZRh/fobWtzpIUomH5snyKnuikFsKZU8NoO76d/YMKHlQyDPXAYhaFwu1+Szwf9nxvbd
    kkO5UQkS4ZO7U0QcCZDD0tXdL3qY3e1wxJMn7QIk7roZss3+vNsX9Z8dggQg
X-ME-Proxy: <xmx:UUQQa-h7CE5EkoZMxY5CSZ3kB5RNsVFHo8zssrv4qwsc_Y2lLwAa3g>
    <xmx:UUQQa3-vlSxdcEQ6yufFmUeAlNtyVhSOjtN5ZJGX0TncqSPCqrgGng>
    <xmx:UUQQa4C-EwC7zR_OxDOh1I--csiAS9Ij3k0-YYvRiKKJS7iZdtW2xA>
    <xmx:UUQQa0LPIz-C02oTb3oPdPq_2HSVUleig5lj2S_iMYgUSIcSaaJjYA>
    <xmx:UUQQa_R1SkjizQdDikOxjEFlp8QYPbFjIhR3lKNzOlqS0IULaFYUADq1>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:16:16 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 16:16:15 +0000
Message-Id: <DNADQW56GCE0.1NJII1C6469MT@pbarker.dev>
To: "Adarsh Jagadish Kamini" <adarsh.jagadish.kamini@est.tech>,
 <docs@lists.yoctoproject.org>
Subject: Re: [PATCH docs v2] docs: document the GPG_SIGN_SERIALIZE variable
From: "Paul Barker" <paul@pbarker.dev>
X-Mailer: aerc 0.22.0
References: <20261202130047.312119-1-adarsh.jagadish.kamini@est.tech>
In-Reply-To: <20261202130047.312119-1-adarsh.jagadish.kamini@est.tech>
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 02 Dec 2026 16:16:25 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10906

On Wed Dec 2, 2026 at 1:00 PM GMT, Adarsh Jagadish Kamini wrote:
> OE-Core now serializes GnuPG signing by default. Document the opt-out
> and how to configure gpg-agent before using it.
>
> [YOCTO #16480]
>
> AI-Generated: Uses Kiro (claude-opus-5.5)
> Signed-off-by: Adarsh Jagadish Kamini <adarsh.jagadish.kamini@est.tech>

Hi Adarsh,

When sending docs patches for OE-core changes which haven't merged yet,
please make that clear to help Antonin.

These docs relate to
  https://lore.kernel.org/openembedded-core/20261202125343.310035-1-adarsh.=
jagadish.kamini@est.tech/T/

Best regards,

--=20
Paul Barker

