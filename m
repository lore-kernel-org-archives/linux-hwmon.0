Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578127;
	b=S0XU72vGsUt+aFfmhbcAWfDDGqfz47IXtiGvYRhB3bEHJP/zPVZ99z7Y0YCMAA0Z/XZO
	 BJLpsQ3KtX/MxJeuzmdVfhdahjGCJb/BrFW2LICUEqnXQ1h2g0TJDc3tCnXOSi6CMYDEk
	 csrJzZh3mclvFDhTs9zbvPNSvMwWDKckPiJU6M8I4f1z+gwj/AvAx1aojE9tkux46XVW3
	 aGGZNEzImjWRzA1+Bgdnu0azdz84QCvfAhbwxEG4APmgJQLQ/q9fZKbEIGg4NEKEPY27S
	 iD7vtLG1v/+truYTTTWZwMjpSlIQThJ5JvsDvoYFgL7ScU5XJv8FGhOcFDby5ptGskA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fi2O4NvWlFXLiLkAyIy+ZHZQmB4GxPI9/XJwm6JCX70=;
	b=jyDLVGpZe8sOoMwF1ZGEOsSnjyUInzUXSW69Umo0r9ufZOQy5qsDgtjokofj1oxC1HwA
	 IejjMRfHgQvNonni+JBis7lHFzr+i1C04ASsSjZaNUlmKkaqNOY34J4wHFd8VmFQjGBWr
	 EW/D6GaNwpg2h1BtQsoUGvwERLYfVkAazM3u7dhCMXAkwGj41fwfqLO89OIKTRg7rUfUt
	 h1K0hzoCqeCCnC8X0hRqZ8BBvcOhQfAC7G0st+muAxhnizumz8AJcaprYqJ63EQvGTQo+
	 9ah1zw4o6y/JXmq6N5NJOiQeX/d9XdRONTV8gyYjJOafwejv9ywNENCdRO7bh92I1qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwbfUkyQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC25606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwbfUkyQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96CD91F000D9;
	Fri, 18 Dec 2026 07:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578126;
	bh=fi2O4NvWlFXLiLkAyIy+ZHZQmB4GxPI9/XJwm6JCX70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QwbfUkyQNqwsrrh/gnK6ByP5/8dSe1mbJxAECbM5s9Qunm5NUJZgoxRa6LBfdrnaD
	 vbNxv85+yI+rLmHFA78qSE9/AQOUbBHlp/S2pzh/lT5InzdCMiPnI4+lejr955pUIf
	 elYPPEXeHj0hnj+j5SchVqSdaxIq/2ix2VGD5fQ04ORpe7cpUa21Ild1YunxwstS3g
	 5rxt+nHUG5IqjhbvqJPvgXDGcFWIJXjhZZB+2LSzLBPdfVvle7DZgsxu4p1IevqVV0
	 HVdwbpyCKOusRqRAX9JI2vismL3VgwCNN5ekaNS/QxiYamzBD7jpXHJFIccmjmDOeq
	 hmSWVu4jNJKGw==
Message-ID: <sashiko-outbox-276887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] hwmon: (pmbus/core) Select page 0 before reading
 registers on probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arthur Korn" <akorn@google.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <a91e0e585c3162306a1f745c61643505100b8609.1797575972.git.akorn@google.com>
References: <cover.1797575971.git.akorn@google.com>
 <a91e0e585c3162306a1f745c61643505100b8609.1797575972.git.akorn@google.com>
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
Date: Fri, 18 Dec 2026 07:15:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: (pmbus/core) PEC fallback in pmbus_init_common()
  misses write NACK
--

commit eb95406c83e6f14bc1a7dc8cd5ef66e6f0587fbc
Author: Arthur Korn <akorn@google.com>

hwmon: (pmbus/core) Select page 0 before reading registers on probe

This commit extracts PEC detection into pmbus_init_pec() and calls
pmbus_set_page() to select page 0 in pmbus_init_common() before reading
status, write protect, or revision registers, retrying without PEC if
PMBUS_CAPABILITY on the prior page falsely enabled it.

> diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus=
_core.c
> index b7f2f0183ab40..4289f21ccafae 100644
> --- a/drivers/hwmon/pmbus/pmbus_core.c
> +++ b/drivers/hwmon/pmbus/pmbus_core.c

[ ... ]

> @@ -3046,15 +3059,30 @@ static int pmbus_init_common(struct i2c_client *c=
lient, struct pmbus_data *data,
>  	client->flags &=3D ~I2C_CLIENT_PEC;
> =20
>  	/* Enable PEC if the controller and bus supports it */
> -	if (!(data->flags & PMBUS_NO_CAPABILITY)) {
> -		pmbus_wait(client);
> -		ret =3D i2c_smbus_read_byte_data(client, PMBUS_CAPABILITY);
> -		pmbus_update_ts(client, 0);
> +	if (!(data->flags & PMBUS_NO_CAPABILITY))
> +		pmbus_init_pec(client);
> =20
> -		if (ret >=3D 0 && (ret & PB_CAPABILITY_ERROR_CHECK)) {
> -			if (i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_PEC))
> -				client->flags |=3D I2C_CLIENT_PEC;
> +	/*
> +	 * Select page 0 before reading status, write protect, or revision
> +	 * registers, as a device may be left on a non-zero or vendor-specific
> +	 * page prior to probe. Do this after PEC detection so chips that
> +	 * enforce PEC on writes do not reject PMBUS_PAGE with a packet error.
> +	 * If a bogus non-0xff byte on the prior page falsely enabled PEC,
> +	 * clear it on -EBADMSG and retry. Ignore other errors here (for
> +	 * example if PB_WP_ALL is set before pmbus_init_wp() runs);
> +	 * data->currpage remains -1 and an unresponsive device will still
> +	 * fail the status register check below.
> +	 */
> +	if (info->pages) {
> +		ret =3D pmbus_set_page(client, 0, 0xff);
> +		if (ret =3D=3D -EBADMSG && (client->flags & I2C_CLIENT_PEC)) {
> +			client->flags &=3D ~I2C_CLIENT_PEC;
> +			pmbus_set_page(client, 0, 0xff);
>  		}

[Severity: Medium]
Can this fallback miss a falsely enabled I2C_CLIENT_PEC when the PMBUS_PAGE
write is NACKed?

pmbus_set_page() writes PMBUS_PAGE before reading it back.  With
I2C_CLIENT_PEC set, SMBus writes append a trailing PEC byte that a non-PEC
slave NACKs, which i2c_smbus_xfer_emulated() and hardware SMBus controllers
report as -ENXIO, -EREMOTEIO, or -EIO rather than -EBADMSG.

pmbus_set_page() returns that write error immediately without reaching the
readback, so I2C_CLIENT_PEC stays latched and data->currpage stays -1.  The
subsequent PMBUS_STATUS_WORD and PMBUS_STATUS_BYTE reads then fail and probe
aborts with -ENODEV.

Retrying without I2C_CLIENT_PEC on any negative return, and restoring it if
the retry also fails (for example when PB_WP_ALL blocks writes), would hand=
le
write NACKs as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797575971.gi=
t.akorn@google.com?part=3D3
