Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892135;
	b=BEc1mRVpLS6b7SslrxDAbShKrUdf/3nTGRHp3tT7Ffho/3KFyeyMIrjkGo7MqWWOAUDC
	 EA/vk2Xd46NnSPz5nu/54OYYIkx54Y8WfWgQWcgVbacEV2xQiBneeO6gSJ6JIcqBRoCIf
	 BspHXSPY00NDQUTrsGQsXCZq5HjXSd3DUPnGUJp4kGn6AzTAWsH01SmGMmX56F22b9L/N
	 WZ7sh7fnV7C5RAQI1rB0RlT48VMaGOope+H7lHJUPSs0mAnXruso69cfHTcUQ3CgXEgDM
	 6UM2wxcTnQUbisxp7Q7cV3KvMXoX3bYdHHKA8kqlzyt8FtumZrBK2n+SRPXYwTPuIAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dNrxoPUJmgoLxsBB9twplUENVNsZoKcRXt2Yp0cSM6Y=;
	b=RB6G5LWPZ3ZPFiUCKO5m0BRRPPAveCObjEqVk2dmmQHJzGtyScIZm5KHKKkBbo50FTAp
	 NNDgKWDT6Vw+zCpgEVgdEUIgoh/aItHIQQvCwfBLqB5jNOmfnaF3QM4JxnIIYaV4jn7mv
	 W8JZlIHLVO+EO2MGI9/27NU+xSyrFXdKPHy/D8Qk6IL4xfeDvli3UcKn3gSOfsF1T7o1V
	 Fd306XCkHI1G4RXSxLr1xPU2ofCPWu3Nl+PNWBVXm12k0PDa/SyhFV+lctFmNd9hjn3Zd
	 KFJSYhNQLF3FrCwChGhqQtnrhGo3mPwqFALf5o/8nN1APypd2aGEKkQIhwZjov0u5sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4PXURTy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8BA606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 22:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4PXURTy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 048CD1F000DB;
	Mon, 21 Dec 2026 22:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892135;
	bh=dNrxoPUJmgoLxsBB9twplUENVNsZoKcRXt2Yp0cSM6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4PXURTyWBVtukfHYG96ngUshbwAmp12f43xlLYgGMXYtrjw/QKX1ZRi8ZYccBK9J
	 KE1AO85X1NZPjWCctcDX5qeSNeGOaEUnA/O+Dc9UxkwcoEKU8M9B+XHBcS5rK1/d5a
	 v8sOy/MUAbNDYhWWxu1MhmTlFqQDr7IlwQJ7oFxgQq4SzAEtzcOlb5wANe6Oq/VPf7
	 s+HadClK7K5zHlBIRSP58rUwPpgk1DiYI2LPqsfKxJHSd3qLB42uU+ln4DaVLFaFEO
	 wg7vTct3NimK2YMsGVAiNFiWNWKnipwfh6HalZMtuglvjPD4T62ByxwHhhSZfFxQZg
	 v0rDZed8s0vYw==
Message-ID: <sashiko-outbox-283404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] hwmon: (it87) Fix in5 and in6 limits on IT8696E
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221221542.12374-5-brian@bmak.me>
References: <20261221221542.12374-1-brian@bmak.me>
 <20261221221542.12374-5-brian@bmak.me>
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
Date: Mon, 21 Dec 2026 22:28:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: it87_update_device() still reads unknown IT8696E in5/in6
  min regs
--

commit 7bf2a3f7d7c292b88b6773ec80a2449bc401eb1e
Author: Brian Mak <brian@bmak.me>

hwmon: (it87) Fix in5 and in6 limits on IT8696E

This commit clamps the in5 and in6 high voltage limits on IT8696E to 0x7f
(1.524 V) and hides their minimum limit attributes to avoid spurious alarms
and writes to undocumented registers.

> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index 3590a85fb3972..4cc2806777ecb 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c

[ ... ]

> @@ -3549,18 +3578,27 @@ static int __init it87_find(int sioaddr, unsigned=
 short *address,
>  /*
>   * Some chips seem to have default value 0xff for all limit
>   * registers. For low voltage limits it makes no sense and triggers
> - * alarms, so change to 0 instead. For high temperature limits, it
> - * means -1 degree C, which surprisingly doesn't trigger an alarm,
> - * but is still confusing, so change to 127 degrees C.
> + * alarms, so change to 0 instead. High voltage limits above the usable
> + * range trigger alarms as well, so change to the highest usable value.
> + * For high temperature limits, it means -1 degree C, which surprisingly
> + * doesn't trigger an alarm, but is still confusing, so change to 127
> + * degrees C.
>   */
>  static void it87_check_limit_regs(struct it87_data *data)
>  {
> -	int i, reg;
> +	int i, reg, high_max;
> =20
>  	for (i =3D 0; i < NUM_VIN_LIMIT; i++) {
> -		reg =3D it87_read_value(data, IT87_REG_VIN_MIN(i));
> -		if (reg =3D=3D 0xff)
> -			it87_write_value(data, IT87_REG_VIN_MIN(i), 0);
> +		if (in_has_low_limit(data, i)) {
> +			reg =3D it87_read_value(data, IT87_REG_VIN_MIN(i));
> +			if (reg =3D=3D 0xff)
> +				it87_write_value(data, IT87_REG_VIN_MIN(i), 0);
> +		}

[Severity: Low]
Should it87_update_device() also guard its IT87_REG_VIN_MIN(i) read with
in_has_low_limit(data, i)?

On IT8696E, every periodic refresh still reads undocumented registers 0x3b
and 0x3d into unused data->in[5][1] and data->in[6][1] cache entries.
Skipping those reads avoids unnecessary I/O and any unknown read side
effects on those registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221221542.1237=
4-1-brian@bmak.me?part=3D4
