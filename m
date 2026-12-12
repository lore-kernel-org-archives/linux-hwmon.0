Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100237;
	b=kv40RYuAqq3YSY1fV3JbBZX+WKzFBDR2HFiesUfB+4itQJHOXiWX8EIfs2Y9DY/i2SOT
	 NpQN7YNt/Klrem1iH2Iqf7AjpiwAeBPvaCPBSksSH6/ySWhWqN8MT1tdsK7UlWB8839up
	 MrxlILxiJFqjtICLl+0q540UknVbzdFm1kNpo8FCnh8luFNge+a/KMqiT59HFdocZZPO1
	 BZYhlrVaxcs62iCjG1wOZ1nYhSzq4Ik5PRJoXx5Fr8viY3Wsbe08JtXq4K59ReWhZsb9O
	 wj0NoqOQigM0J1q6kFqjcAovamOwNPFgmNviSBuFk0eiMjLadvZ9jtWdZ1sNiXHRbkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RpA/w6jOsndk17Qiea/ehs4vjoGJ3TLLq4SiLy/nioI=;
	b=E+Vl2hrTLcNT79fz1wevrayZpVCg29KBUhB5c3LSx1AScSDpiUJqDUlBCZDa8PVSrG+j
	 rhh2D+2e++XQhUCCac6AQky1tVtsDaw9sB/q7nJqPxA3kEl/FFe0fGmVhZAAOMefPvO/U
	 qacXbHrfyualWoFtaTgtDH2bgoOyWGIo9B028qArlKl9BUyWJBSMoKBxR089tzr97tRkQ
	 7vQY2J9wkWwJBjJIos2lJHYfbLQr8/NC44BL45vxDy2nE0hZNTcRSFLVEkVU1xYGxtj+k
	 D/lhStWLx0Co/QJGah7F7vcK1SR4vvCsbiGC9wZBOUgnlBPds2OoB/ws+8g8kntvbBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGMqsHLx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B0F606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 18:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGMqsHLx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF401F00936;
	Sat, 12 Dec 2026 18:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100236;
	bh=RpA/w6jOsndk17Qiea/ehs4vjoGJ3TLLq4SiLy/nioI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cGMqsHLxKq5tTkblGvJmC12TaipJd507BKmG6xeyW7Rwxm9aRAynejQ+ebwMWFr2R
	 qgwgwDDsF/TuIPNI2RrCQ4qSOmsNpHEgvnMn8apR/4RPQ+MHcrZEgF+GOgDNJo5zb6
	 38oCfRCwTggIsIDfBKiuiuX1E+yWbrY3yLgb6HP30nwLcCsWlFKqNIbP6cnKeH5iLi
	 CR8oIbpZnUOLObLhckMieiHULhT6jcg5m/I8ZBzml+zo5qaLLkpRVS/s5GSkZfebS5
	 nGFQ73kaDEMeKhK8AMW4zcLToZWYnNgwfFZnHhtVHk/kQKK3ubG1Yzmer7zMwOOtpH
	 CelD5SWbzqaoA==
Message-ID: <sashiko-outbox-265887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/4] platform/x86: huawei-wmi: add keyboard backlight
 LED and timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <denis@mfthesun.ru>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261212180843.352993-3-denis@mfthesun.ru>
References: <20261212180843.352993-1-denis@mfthesun.ru>
 <20261212180843.352993-3-denis@mfthesun.ru>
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
Date: Sat, 12 Dec 2026 18:30:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/x86: huawei-wmi: LED_CORE_SUSPENDRESUME breaks EC
  mode preservation
--

commit 02a0839a15547ceb8203c707b57e1a794e5a17cc
Author: Denis Yakovlev <mfthesun@vivaldi.net>

platform/x86: huawei-wmi: add keyboard backlight LED and timeout

This commit adds a platform::kbd_backlight LED class device and a
stop_timeout sysfs attribute for Honor MagicBook laptops using the HWMI
\GKBM/\SKBM and \GKBT/\SKBT methods, and notifies userspace when Fn+Space
changes the backlight mode.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 6671bdca1d0d3..2305d8b5abe58 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c

[ ... ]

> +static void huawei_wmi_kbd_led_setup(struct device *dev)
> +{
> +	struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> +	u8 mode =3D 0;
> +	int err;
> +
> +	huawei->kbd_available =3D false;
> +
> +	if (!acpi_has_method(NULL, "\\GKBM") || !acpi_has_method(NULL, "\\SKBM"=
))
> +		return;
> +
> +	err =3D huawei_wmi_kbd_mode_get(&mode);
> +	if (err || huawei_wmi_kbd_mode_to_brightness(mode) < 0)
> +		return;
> +	huawei->kbd_cdev.name =3D "platform::kbd_backlight";
> +	huawei->kbd_cdev.max_brightness =3D 2;
> +	huawei->kbd_cdev.brightness_set_blocking =3D huawei_wmi_kbd_led_set;
> +	huawei->kbd_cdev.brightness_get =3D huawei_wmi_kbd_led_get;
> +	huawei->kbd_cdev.flags =3D LED_BRIGHT_HW_CHANGED | LED_CORE_SUSPENDRESU=
ME;
> +	huawei->kbd_cdev.groups =3D huawei_wmi_kbd_groups;
> +
> +	if (!devm_led_classdev_register(dev, &huawei->kbd_cdev))
> +		huawei->kbd_available =3D true;
> +}

[Severity: Medium]
Does setting LED_CORE_SUSPENDRESUME here break EC mode preservation across
suspend and resume?

The commit message states that raw EC modes, including the auto mode, are
preserved across suspend/resume using driver PM callbacks, but
huawei_wmi_driver has no PM callbacks and instead delegates suspend/resume =
to
the LED core.

On resume, led_classdev_resume() writes cached led_cdev->brightness via
huawei_wmi_kbd_led_set().  Since HWMI_KBD_MODE_AUTO maps to brightness 1
while huawei_wmi_kbd_led_set() maps 1 only to HWMI_KBD_MODE_LOW, resuming
overwrites auto mode with low mode.

Fn+Space events also call led_classdev_notify_brightness_hw_changed(), which
does not update led_cdev->brightness.  Unless userspace reads or writes
brightness before suspend, led_classdev_resume() restores the stale cached
value and discards the Fn+Space change.

Dropping LED_CORE_SUSPENDRESUME and saving/restoring the raw mode via
huawei_wmi_kbd_mode_get() and huawei_wmi_kbd_mode_set() in driver PM
callbacks would preserve both HWMI_KBD_MODE_AUTO and Fn+Space changes as
described in the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212180843.3529=
93-1-denis@mfthesun.ru?part=3D2
