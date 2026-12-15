Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377505;
	b=il9n79N6LPZnBqNOoEglDwoXWhpWOYRVxpszMtytj4Q13rT2RzTaG4kejt1bSHobQ/xp
	 5d+D0BKvWkiaJBL5MoT1wQZu6/3h8IZMYh/pp6ZDbDrkgpL/3VaCGFGksu8jCkURaZYBL
	 3ckNlrQIe8go9L54eTVmlrb+6m4T8Q4uN4u7lgsJiG4sMK0rpJUSIweaiYm9l1KJGITtg
	 aogE6BShBFyN2SiOSWS6nefVU9I80t2GKCkXAfgaBGUL7nVefyACjbwHOC/QPos82KDHy
	 OWv2Vlsa9FKWfoNDuK0oY/I+dtC8feff2Scw2EKtUEO0MbVyercOa3Hc9aFCEcuTT3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377505;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IPId5qhNxY6NCdpn/fxT4MVvMqC4qYU4iGRup1NGxTs=;
	b=UkU0P+/xyh/6dYJ4R4ZHpp/m5zZy1SAFAmpXJkjnztRRb2+dxUfyDC9CoHa6jxwH0duT
	 /4P/dSeLsnO04eM1gf4gdKy6UjiQhn13xmhEolBR6rg9eptICcysEBLQg+q7BtQA5ZH2U
	 rHweTtqkw4YtwQvuzj8znIVJZekFPt9RAcYnoo4OIxP7qQwUdSobZMOaBd2tB8qJLUK8R
	 N0D7pxkjm0o4k+2Mw5FyxbamANHbYo2uTb5EF6SjFzy1ZGJccZiL1eAX7dts72E8Jqc/x
	 0ygVcwFlwSX9MgCKwTT08VZbv1sm3fqpqh5R+22KMGNYRz/h1AEybdInGbnDaQYydwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2pGhdG6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80129606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 23:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2pGhdG6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4839A1F00936;
	Tue, 15 Dec 2026 23:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377505;
	bh=IPId5qhNxY6NCdpn/fxT4MVvMqC4qYU4iGRup1NGxTs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P2pGhdG67+oEZV6gmcNwkoXsUshP4/LfbXsfG9UHWUREtImGoxDGUYqrfcFu+/53n
	 sdQzQR971Tlf5ZLAyz5hxpPd/XAFErRnXOiPPAclu+gXXrIQlIhIwZdcYEeN0oC/0X
	 tEx0h/YDqivhr84yl0aj5BZ/VVPx45bYyz9iG59l9Ps2m00HwrpqsQ+X122QJBj2il
	 lczCbRQ+9V5HBuFUlyQXayhQjZgqIN0kBQF0uWEl7XdNRpe+0AXdoQetIcpxqDvA0M
	 Fc7yLsIKF4Fs3YtGvDdWBDWOzuZWyXzBLTe/bV3ZzSwt5ZPe8k6BGllrcWunWUwC2X
	 uKuBDCxA14XJg==
Message-ID: <sashiko-outbox-271591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] platform/x86: huawei-wmi: Fix stale charge
 thresholds on MateBook 16s
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hyaXN0b3BoIE3DvGxsbmVy?= <christophm30@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261215232341.2420890-2-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-2-christophm30@gmail.com>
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
Date: Tue, 15 Dec 2026 23:31:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/x86: huawei-wmi: unlocked WMI pair in
  huawei_wmi_battery_set()
--

commit 11c8d95b5d99cd007bfa9808f8c4e684f62fa156
Author: Christoph M=C3=BCllner <christophm30@gmail.com>

platform/x86: huawei-wmi: Fix stale charge thresholds on MateBook 16s

This commit adds a battery_off_stale quirk for the Huawei MateBook 16s
(CREF-XX) so that disabling battery protection first writes 0-99 before
sending 0-100, and reports 0-99 or 0-0 back to user space as 0-100.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 96ee9a97c9b8f..8cf99cc4dfb4e 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c

[ ... ]

> @@ -370,6 +391,21 @@ static int huawei_wmi_battery_set(int start, int end)
>  		msleep(1000);
>  	}
> =20
> +	/*
> +	 * Other models silently ignore 0-0, but store 0-99. So set 0-99 before
> +	 * turning battery protection off; huawei_wmi_battery_get() reports it
> +	 * as 0-100. This means that 0-99 can't be used as a limit, so it turns
> +	 * battery protection off, too.
> +	 */
> +	if (quirks && quirks->battery_off_stale && start =3D=3D 0 && end >=3D 9=
9) {
> +		arg.args[3] =3D 99;
> +		err =3D huawei_wmi_cmd(arg.cmd, NULL, 0);
> +		if (err)
> +			return err;
> +
> +		arg.args[3] =3D 100;
> +	}
> +
>  	err =3D huawei_wmi_cmd(arg.cmd, NULL, 0);
> =20
>  	return err;

[Severity: Medium]
Can a concurrent threshold write interleave between these two
huawei_wmi_cmd() calls and leave stale thresholds stored in firmware?

huawei_wmi_call() only holds huawei->wmi_lock around a single
wmi_evaluate_method() call, and the sysfs store handlers do not serialize
calls to huawei_wmi_battery_set().

CPU0                                 CPU1
huawei_wmi_battery_set(0, 100)
  huawei_wmi_cmd(0, 99)
                                     huawei_wmi_battery_set(40, 80)
                                       huawei_wmi_cmd(40, 80)
  huawei_wmi_cmd(0, 100)  <-- disables protection, 40-80 stays stale

CPU1 stores 40-80 after CPU0 writes 0-99, and CPU0's trailing 0-100 then
turns battery protection off without overwriting 40-80.  Subsequent
BATTERY_THRESH_GET calls report stale 40-80 thresholds even though
protection is off.

Serializing battery threshold operations with a mutex would keep the
two-step update atomic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215232341.2420=
890-1-christophm30@gmail.com?part=3D1
