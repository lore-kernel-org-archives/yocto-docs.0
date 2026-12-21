Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.46712.1797845107695865133
 for <docs@lists.yoctoproject.org>;
 Mon, 21 Dec 2026 01:25:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=nLbWJue0;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 666D91A1B78;
	Mon, 21 Dec 2026 09:25:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3374960360;
	Mon, 21 Dec 2026 09:25:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 67CE0103C1ABE;
	Mon, 21 Dec 2026 10:25:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797845104; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aLmpR27wuuorIdegqORe1BYxUd1W2TQEg188ozYtyCA=;
	b=nLbWJue0wA/HqZI8BjrMczEIjHozoUpl2Uby/WdFV5qn4yB1iizLIxLRj9mGxEh93VBdZX
	Ay1WsuLeBDHv6BGUHadXXN6+VB1V4p1c4D9LVOpzNQpY/W+JCG3Ublmw/usgyuaTrxsSXn
	VIUji5r4iR+NCBf6H5hycsQiV2Glil/5ydfUby+AuoNx4ZaddMqwqQgeFJbbsJFOUXHBtN
	ELyXLLxTwg2tY3s1USP86gX8lA/HFjI/xgQAz0bNQZKP1mpKt+HxKiGiw4xbej7gWh1Kf3
	73Dq2qCZYvHR5chS8eUh2jv/PwFyFHlzh17lPM/WoT0wNdVZ9W6rMVgHoLpVqg==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 10:25:02 +0100
Message-Id: <DNQAWE3T0MJM.BLM334LJINUP@bootlin.com>
Subject: Re: [docs] [PATCH 1/1] ref-manual: document platform-specific boot
 architecture
Cc: "Quentin Schulz" <quentin.schulz@cherry.de>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <jon.mason@arm.com>, <docs@lists.yoctoproject.org>
References: <20261218143230.1895-1-jon.mason@arm.com>
 <20261218143230.1895-2-jon.mason@arm.com>
In-Reply-To: <20261218143230.1895-2-jon.mason@arm.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Mon, 21 Dec 2026 09:25:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10984

On Fri Dec 18, 2026 at 3:32 PM CET, Jon Mason via docs wrote:
> Describe common boot-component roles without prescribing one sequence
> for each architecture. Replace the proposed virtual targets with the
> existing provider and EFI settings, and use meta-arm's FVP Base to show
> how TF-A selects its BL33 payload separately. Clarify that these
> settings do not validate a complete boot chain.
>
> The 6.1.1 docs built with Sphinx -W; make checks and sphinx-lint passed.
>
> AI-Generated: ChatGPT, GPT-6
> Signed-off-by: Jon Mason <jon.mason@arm.com>
> ---
>  .../ref-manual/boot-architecture.rst          | 213 ++++++++++++++++++
>  documentation/ref-manual/index.rst            |   1 +
>  2 files changed, 214 insertions(+)
>  create mode 100644 documentation/ref-manual/boot-architecture.rst
>
> diff --git a/documentation/ref-manual/boot-architecture.rst b/documentati=
on/ref-manual/boot-architecture.rst
> new file mode 100644
> index 000000000000..165c4ad32f6f
> --- /dev/null
> +++ b/documentation/ref-manual/boot-architecture.rst
> @@ -0,0 +1,213 @@
> +.. SPDX-License-Identifier: CC-BY-SA-2.0-UK
> +
> +*****************************************
> +Boot Architecture and Firmware Components
> +*****************************************
> +
> +This chapter describes common boot-component roles and the Yocto Project
> +settings used to select and assemble them. Boot order, image packaging,
> +and update methods depend on the system-on-chip (SoC) and board; there
> +is no boot sequence shared by every platform of an architecture.
> +
> +Boot-component roles
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +A component may perform several roles, and several components may
> +perform the same role at different points in one boot flow:
> +
> +-  **Boot ROM:** Code executed after reset that loads or starts later
> +   software. Its behavior is defined by the SoC.
> +
> +-  **Early loader:** Code that initializes enough hardware to load
> +   later images. `U-Boot` TPL and SPL are examples. Some boards use a
> +   vendor-supplied double data rate (DDR) memory initialization binary
> +   instead of U-Boot TPL.
> +
> +-  **Platform firmware and secure payloads:** Code that can provide
> +   privileged runtime services or initialize a secure world. Examples
> +   include `Trusted Firmware-A` (TF-A), `OP-TEE OS`, and system control
> +   processor firmware. `Trusted Firmware-M` runs on an M-profile
> +   security subsystem on some systems; it does not imply a fixed stage
> +   in the A-profile processor's boot sequence.
> +
> +-  **Bootloader or boot firmware:** Software that loads later images
> +   or an operating system. U-Boot, firmware built with `EDK II`
> +   (EDK2) implementing the Unified Extensible Firmware Interface
> +   (UEFI), `barebox`, and `coreboot` are examples. A bootloader may
> +   also expose a shell or UEFI services.
> +
> +-  **OS loader or boot method:** Software or built-in functionality
> +   that selects and loads an operating system. `GRUB` and
> +   `systemd-boot` are separately built loaders. U-Boot can load a
> +   kernel using its own extlinux boot method and ``extlinux.conf``
> +   parser, without a separate Syslinux binary. U-Boot can also
> +   launch a UEFI application such as GRUB.
> +
> +These roles do not imply a fixed sequence. For example, U-Boot SPL can l=
oad
> +TF-A and U-Boot proper from one Flattened Image Tree (FIT) image;
> +TF-A can then enter U-Boot proper. On another board, TF-A can enter
> +EDK2-based UEFI firmware instead. coreboot can load EDK2 or GRUB as
> +a payload.

You introduce these roles but they aren't used anywhere else in the documen=
t. It
would make sense to reuse these terms below to say things like (just a made=
-up
example):

 The ``virtual/bootloader`` target can provide the **Bootloader or boot
 firmware** or **Early loader**.

> +Build-time selection
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The existing ``virtual/bootloader`` target lets metadata request a

Remove "existing" here.

> +bootloader without naming its recipe. U-Boot, barebox, and the
> +``edk2-firmware`` recipe in ``meta-arm`` can provide it. When a build
> +requests that target, :term:`PREFERRED_PROVIDER` selects a provider;
> +for example::
> +
> +   PREFERRED_PROVIDER_virtual/bootloader =3D "edk2-firmware"
> +
> +Another configuration may choose ``u-boot`` or ``barebox`` when the
> +corresponding provider is available. The preference does not add a
> +bootloader to the build or configure TF-A's BL33 image. A TF-A recipe

This user does not know what BL stands for here, it's never introduced. Als=
o,
this feels like you're giving an example? Why talk about TF-A's BL33 image =
here?
This is very specific to Arm.

> +that packages BL33 must separately arrange for its image and any
> +required build dependency. For build-time provider behavior, see
> +:ref:`dev-manual/new-recipe:Using Virtual Providers`.
> +
> +In ``meta-arm``, FVP Base is tested with U-Boot or EDK2-based UEFI

At this point, the reader doesn't know what FVP Base is, it would be better=
 to
introduce what it is first.

> +firmware as TF-A's BL33. Each CI variant sets the provider preference
> +and separately selects TF-A's BL33 image and direct recipe dependency.
> +The provider preference alone does not select BL33 or prevent both
> +direct dependencies from being enabled.

I feel like this is somewhat specific. Is this supposed to be an example? I=
f so,
can you start the paragraph with "For example, ..."? Can you do that to any=
where
you are giving examples, to help understand why <something specific> is men=
tioned?

> +For supported EFI image types, :term:`EFI_PROVIDER` chooses the EFI
> +bootloader used for image assembly, such as ``grub-efi`` or
> +``systemd-boot``. The :ref:`ref-classes-barebox` class also allows
> +``barebox`` as the :term:`EFI_PROVIDER`. For example::
> +
> +   EFI_PROVIDER =3D "systemd-boot"
> +
> +GRUB and systemd-boot are separately built OS loaders; barebox can
> +also provide ``virtual/bootloader``.

Not sure what the point of this sentence at this point in the document. Wha=
t's
the relationship between the first part of the sentence and the second part=
?

> +This setting is distinct from
> +:term:`PREFERRED_PROVIDER` for ``virtual/bootloader`` and does not
> +select the EDK2 firmware recipe.
> +EDK2-based firmware can launch GRUB, systemd-boot, or a kernel EFI stub.

This sentence comes a bit out of the blue: why talk about EDK2-based firmwa=
re
here if it is not provided by EFI_PROVIDER, which you just introduced? And =
why
say here that it can launch GRUB, systemd-boot, etc.?

> +These settings do not validate a complete boot flow. Machine metadata
> +must provide compatible dependencies, images, and handoffs for its
> +required boot components.
> +
> +The :ref:`ref-classes-uboot-extlinux-config` class can generate
> +``extlinux.conf`` for U-Boot's extlinux boot method.
> +For U-Boot FIT images, see :ref:`ref-classes-uboot-sign` and the
> +:term:`UBOOT_FIT_ARM_TRUSTED_FIRMWARE` and :term:`UBOOT_FIT_TEE`
> +variables. These describe image contents, not an architecture-wide
> +boot order.
> +
> +Arm execution states
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +For Armv8-A, ``AArch32`` and ``AArch64`` name 32-bit and 64-bit
> +execution states. ``A32`` and ``T32`` are the AArch32 instruction sets;
> +``A64`` is the AArch64 instruction set. ``Arm32`` is an informal name
> +for 32-bit Arm, not a label limited to Armv6 or earlier. An Armv8-A
> +processor may support AArch32, AArch64, or both. These names do not
> +prescribe a boot flow.

I would remove this section entirely: you're not reusing the concept of
execution state anywhere else in this document, and those execution state a=
re
probably documented better in Arm's documentation. You can add a link in th=
e
References section, that should be enough?

> +Platform examples
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The examples below illustrate different handoffs. They are not
> +required flows for the named processors or firmware projects.
> +Parentheses enclose an optional handoff that returns to its caller.
> +
> +AArch64 Arm reference platform
> +------------------------------
> +
> +One TF-A flow on an Arm reference platform is shown below. The ``BL``
> +numbers follow TF-A's boot-stage naming::

Replace :: -> : and use

.. code-block:: text

Same for second example below.

> +   TF-A BL1
> +      -> BL2
> +      -> BL1
> +      -> BL31
> +      -> (BL32 -> BL31)
> +      -> BL33 (U-Boot or EDK2-based UEFI firmware)
> +      -> OS loader or kernel
> +
> +BL2 loads later images, and BL31 can initialize a secure-world BL32
> +payload before entering the normal-world BL33 image. A platform can
> +omit BL1 or use another loading arrangement. BL33 can load the kernel
> +directly or start a separate OS loader.

Who can provide BL2/BL1/BL31/BL32? Examples help understanding.

> +AArch64 Rockchip platform
> +-------------------------
> +
> +One Rockchip flow uses U-Boot's early stages::
> +
> +   Boot ROM
> +      -> U-Boot TPL or vendor DDR binary
> +      -> U-Boot SPL
> +      -> TF-A BL31
> +      -> (OP-TEE OS -> BL31)
> +      -> U-Boot proper
> +      -> kernel or another payload
> +
> +SPL can load TF-A, an optional OP-TEE OS payload, and U-Boot proper
> +from a FIT image. The image contents and handoffs vary by board. A
> +vendor binary and an open implementation can be alternatives for one
> +stage without making every component in the boot flow mutually
> +exclusive.

Is this a implementation of the "AArch64 Arm reference platform", which wou=
ld
help understand the previous example above? If so I would make this section=
 and
the previous one a single section, link the two.

Can we also make these components relate to the virtual/bootloader and
EFI_PROVIDER OpenEmbedded components? Even go further and explain which sta=
ge
stand for which in your "Boot-component roles" section?

> +Other architectures
> +-------------------
> +
> +On RISC-V systems, `OpenSBI` may provide the Supervisor Binary Interface
> +before a bootloader or kernel; an earlier stage such as U-Boot SPL may
> +load it. On x86 systems, BIOS-compatible or UEFI firmware can launch
> +an OS loader, while UEFI can also launch a kernel with an EFI stub.
> +Neither architecture requires one fixed sequence of these components.

It would be better to introduce real example for RISC-V and x86 systems, ra=
ther
than quickly skimming over it. Otherwise this document feels too Arm-specif=
ic.

> +Boot updates
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The boot flow does not determine how firmware is updated. For example,
> +a machine may use redundant boot partitions, UEFI capsules, or an
> +update framework. Packaging, rollback, and recovery are separate
> +machine-specific choices.

Add links for each example, if you can?

> +Security
> +=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +Secure Boot authenticates selected images according to a platform's
> +chain of trust. The root of trust, verified images, keys, and recovery
> +behavior depend on the platform; not every stage necessarily verifies
> +the next one. TF-A Trusted Board Boot, U-Boot FIT verification, and
> +UEFI Secure Boot are possible mechanisms.

Add links for each example, if you can?

> +Building signed images and provisioning their verification keys or
> +hardware root of trust are separate tasks; provisioning is
> +platform-specific.
> +
> +Measured Boot records measurements of selected components for later

Add a link to something that explains measured boot?

> +appraisal or attestation. It does not by itself prevent execution of
> +an untrusted image. A system can use both authentication and
> +measurement.
> +
> +References
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +-  `Arm A-profile architectures
> +   <https://www.arm.com/architecture/cpu/a-profile>`__
> +
> +-  `Trusted Firmware-A firmware design
> +   <https://tf-a.docs.trustedfirmware.org/en/latest/design/firmware-desi=
gn.html>`__
> +
> +-  `EDK II project <https://github.com/tianocore/edk2>`__
> +
> +-  `coreboot documentation <https://doc.coreboot.org/>`__
> +
> +-  `U-Boot extlinux boot method
> +   <https://docs.u-boot.org/en/latest/develop/bootstd/extlinux.html>`__
> +
> +-  `UEFI on U-Boot
> +   <https://docs.u-boot.org/en/latest/develop/uefi/uefi.html>`__
> +
> +-  `U-Boot Rockchip platform guide
> +   <https://docs.u-boot.org/en/latest/board/rockchip/rockchip.html>`__
> +
> +-  `U-Boot binman FIT entries
> +   <https://docs.u-boot.org/en/latest/develop/package/entries.html>`__
> diff --git a/documentation/ref-manual/index.rst b/documentation/ref-manua=
l/index.rst
> index aa1a63e0500b..2456f56c37ee 100644
> --- a/documentation/ref-manual/index.rst
> +++ b/documentation/ref-manual/index.rst
> @@ -12,6 +12,7 @@ Yocto Project Reference Manual
> =20
>     system-requirements
>     yocto-project-supported-features
> +   boot-architecture

I think this should make its way to the BSP manual rather that reference ma=
nual.
https://docs.yoctoproject.org/bsp-manual/index.html

Thanks,
Antonin
