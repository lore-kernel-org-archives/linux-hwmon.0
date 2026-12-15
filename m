Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377750;
	b=JnTVY4oPrO1AZdSRIml2VDDDXtTWfFx7dgKCOj4cTS7/94qWCc+6ZZ+7SXuAWeqlZgO2
	 BtFfttM63qipQvEznpxwLSH7DvnYz59D/GYObiSbIkpkoOfBZ6CgPxRzxIV9XBSAXBHX+
	 Dby+HStYX9ZyHfOC76aP+xkcZmpKrJG+nImY4SCHrXwi0eVQRi01idcwnwybZTcX/iiSs
	 mAxU6gf3FUI3Nji3gyeubycc/ryED8iF2jnmNn1RInD0cfkqSKApCL4hhDeADH3E9LODP
	 fY4SA6pQFaPO0QNNRrM5+RLxDPGilkOat0Frq2Dkz2VLN3dx7M/dtwNsuOIbIJkMcXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377750;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ttCSMnU+SFeJ8sdHJ2rIuAaY2foSHOn6v4dciSLOshE=;
	b=V1x4iIJLeT6mtWhVptOP38Ax7dm0BjqbKtz9acs2SO3CPmrwp5QFovQPwuQ6oXj3/vXx
	 eBUzWW2hSb1VmlT7j1DjFCFaFhL1/DK6UGMGTiaMiBCE7J7Qlfr9iWyZaJXsk2mnlZ8bp
	 uUvc70kgJ0zQpLdWFkWT4qin9BKF/gyzfRxT/hd0aF2kMV9s54IrLS7RME3mIF7ZuQdq3
	 p5d5QkhRi518vsH5UQyP77fiqle3z0nDTYl+HFbo/3zgy9U57d7V9WyyqPJomB/UIK7wQ
	 E0ULWKnlSX94dFJeJl1DofuP6zLiJhDc6/ANhvXfcLAKo9VozZ3SLVgBca5jmJQYDHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrN1pcSH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1670606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 23:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrN1pcSH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D3F1F00936;
	Tue, 15 Dec 2026 23:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377750;
	bh=ttCSMnU+SFeJ8sdHJ2rIuAaY2foSHOn6v4dciSLOshE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mrN1pcSHns89ZT7kwvqPZX4tX/CaYDIksyPFRPq9HSqWkaeS+OoJjDzAH5UFp2oL1
	 AdZtmNBc06ThtoLmWmqkzUIWtO5x8jcxH73mNdctbUoC1a6YFN/a2cVBJWZWQm9yFy
	 Oz+dkcxVlkDJ2ph0dtWa9KbaK/F9v4lhSV5u13bpfDeoK5yt8dPVe4WWo+c/2WD3e+
	 eJlOhHu46XLS5WG0US7iviE96eiv2PbRe6yvHDpsDuprtNcSpz6VPPuSiwKS+/xlTj
	 Qp16f1XwpSKUWRX6CGIuPDT1PGGabOnEemewmSV16QZx7/NaRIIMJREJu4quLh+ZzX
	 QgQTl+fFdqtVA==
Message-ID: <sashiko-outbox-271607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] platform/x86: huawei-wmi: Add keyboard backlight
 support for MateBook 16s
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hyaXN0b3BoIE3DvGxsbmVy?= <christophm30@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261215232341.2420890-3-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-3-christophm30@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 23:35:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] platform/x86: huawei-wmi: NULL dereference in
  huawei_wmi_i8042_filter()
- [Low] platform/x86: huawei-wmi: stale static state in
  huawei_wmi_i8042_filter()
--

commit 16de14aee353794f097d19cfa1206911d86c4683
Author: Christoph M=C3=BCllner <christophm30@gmail.com>

platform/x86: huawei-wmi: Add keyboard backlight support for MateBook 16s

This commit adds an LED class device for the keyboard backlight on the
Huawei MateBook 16s using WMI commands, and installs an i8042 filter to
catch the Fn+F3 scancodes and notify userspace of hardware brightness
changes.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 8cf99cc4dfb4e..f406cec86f129 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c

[ ... ]

> @@ -336,6 +346,121 @@ static void huawei_wmi_leds_setup(struct device *de=
v)

[ ... ]

> +static bool huawei_wmi_i8042_filter(unsigned char data, unsigned char st=
r,
> +				    struct serio *port, void *context)
> +{
> +	struct huawei_wmi *huawei =3D context;
> +	static bool extended;
> +
> +	if (str & I8042_STR_AUXDATA)
> +		return false;
> +
> +	if (data =3D=3D 0xe0) {
> +		extended =3D true;
> +		return true;
> +	}

[Severity: Low]
Can the function-local static extended flag carry stale state across a
sysfs unbind and rebind?

huawei_wmi_driver allows unbind/rebind via sysfs, and removing the filter
does not clear extended.  If unbind happens after an 0xe0 byte, the first
normal scancode after rebind will be treated as an extended scancode.
Storing this flag in struct huawei_wmi and resetting it on setup would
avoid that.

Also, if two 0xe0 bytes arrive back-to-back, the second overwrites
extended without forwarding the first 0xe0 via serio_interrupt().

> +
> +	if (!extended)
> +		return false;
> +
> +	extended =3D false;
> +
> +	switch (data) {
> +	case KBD_BACKLIGHT_KEYDOWN:
> +		return true;
> +	case KBD_BACKLIGHT_KEYUP:
> +		schedule_work(&huawei->kbd_hotkey_work);
> +		return true;
> +	default:
> +		/* Pass on the filtered 0xe0 before the current byte */
> +		serio_interrupt(port, 0xe0, 0);
> +		return false;
> +	}
> +}

[Severity: Medium]
Can port be NULL when serio_interrupt() is called here?

i8042_handle_data() invokes i8042_filter() with a NULL serio pointer
whenever port->exists is false:

drivers/input/serio/i8042.c:i8042_handle_data() {
	...
		port =3D &i8042_ports[port_no];
		serio =3D port->exists ? port->serio : NULL;
	...
		filtered =3D i8042_filter(data, str, serio);
	}

	if (likely(serio && !filtered))
		serio_interrupt(serio, data, dfl);
}

For example, during i8042_remove(), i8042_stop() clears port->exists and
port->serio before i8042_free_irqs() frees the keyboard IRQ.  If an 0xe0
followed by a non-hotkey byte arrives in that window, serio_interrupt()
dereferences &serio->lock, causing a NULL pointer dereference in hard IRQ
context.  Guarding the call with if (port) avoids the crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215232341.2420=
890-1-christophm30@gmail.com?part=3D2
