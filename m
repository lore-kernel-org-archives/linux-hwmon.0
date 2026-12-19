Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797652044;
	b=PXKH33F+wZkc27vc+DvGEs0l/eOVT8YnZXe1hdQyyk6lB8FceGg6VWoCDKDrXVlFx//Y
	 qlO/hm+/nkMN3o/yS+8bbRq8t+BJzRzmeYHWheUizVCLYIvj4w5mS+kb3ZRNl4CVQlvsm
	 uLpjmKrN2UlaiORs6PcSGZ0G7VhIDYwIc9Lh8kwDIFqUQ9EBvH8UsH+DwH04zqYHErozB
	 /K3ON2lZRwtSfHNzTg6jKVhTM67vWZrD1QSaGt38d+hYoAf2s9jixYDxNW9o6/4v2Fcfj
	 7ceOFl2d/m7DS1U2ejj2fpa4fbRmdIejypMyvPA/tdCjoHFvorcmfOeegX9eCaoOHCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ztEVsJeuZzpDoDzbIfsIwH+zqZOTmcPho/5tfDoNAzU=;
	b=x9FTca97WGJ0wPDwPD5ShlSMMyW/mfhHABQIY3sf5jRBY9400BOEaJQ24nOzv3gnGHYC
	 bYTusVm+OIuQBS+4v3TGz8fU2b+ia9fz3sWOA1ND2BmQ68D1rPWtYm0YO2V1JjHS2FiOy
	 uoQCwe77gvHQNzg0xEqsVmXT5aEbgQLA8wu7i3Nn/NzAAOo4g16SERW57heGMjENZAp4e
	 B7+Xf86k+8JskGfuXsVtdKazb+ntdQJoBJq+AAUY6wx3/fDsUuXQQWqvnSzRyWQHNbYHe
	 NJ5fC3MnQO/Po+R6eFOaAu8h90rb18iiogpTHGnMLhYiPwOgYAOTJIUspq+e7a0xVhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCNKYg9m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D529606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 03:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCNKYg9m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B72201F000D9;
	Sat, 19 Dec 2026 03:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797652043;
	bh=ztEVsJeuZzpDoDzbIfsIwH+zqZOTmcPho/5tfDoNAzU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fCNKYg9mWnjy7h1DtmmuH0NKbzKEF+AWVI0EUoXjCdpyjayzz3dXAJ8IRhZcsDNEe
	 IEUuxM9XTp2ddxtRvqH0llDPyrrMuPGjjDUXSpBfCUPYkdX3kJAZr2HN9ci6hXSFij
	 w6tHdJx4fwfhFhQ9fUZ8uILOuNLW5esJz7kKiMKpRCfgT0t/kQAtMsA/nb084qNOXU
	 UXXaNr6rKiM7fLzjus7a3iTBlylttk0dWOr1xDyBPgWISDqgKPm5oGUVHc1p1gYfAg
	 E6oOFlcXkADL2CUAH2TO1codIdF4kD41vd53bgfpAXUvyemtoiDCNrStLFlbRa2s09
	 oMunRCJWAwFZA==
Message-ID: <sashiko-outbox-278962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] hwmon: (max31827) Serialize temp1_resolution sysfs
 callbacks with hwmon_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guenter Roeck" <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261219033939.4045643-3-linux@roeck-us.net>
References: <20261219033939.4045643-1-linux@roeck-us.net>
 <20261219033939.4045643-3-linux@roeck-us.net>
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
Date: Sat, 19 Dec 2026 03:47:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: temp1_resolution_store() skips st->resolution update on
  restore error
--

commit f610e2ee3863a980a42b24dec67099eca6ee7da5
Author: Guenter Roeck <linux@roeck-us.net>

hwmon: (max31827) Serialize temp1_resolution sysfs callbacks with hwmon_lock

This commit acquires guard(hwmon_lock)(dev) in temp1_resolution_show() and
temp1_resolution_store(), and moves the st->resolution update after
shutdown_write() succeeds.

> diff --git a/drivers/hwmon/max31827.c b/drivers/hwmon/max31827.c
> index 05de449636372..4050df125d9cd 100644
> --- a/drivers/hwmon/max31827.c
> +++ b/drivers/hwmon/max31827.c

[ ... ]

> @@ -466,14 +469,18 @@ static ssize_t temp1_resolution_store(struct device=
 *dev,
>  	if (idx =3D=3D ARRAY_SIZE(max31827_resolutions))
>  		idx =3D ARRAY_SIZE(max31827_resolutions) - 1;
> =20
> -	st->resolution =3D idx;
> +	guard(hwmon_lock)(dev);
> =20
>  	ret =3D shutdown_write(st, MAX31827_CONFIGURATION_REG,
>  			     MAX31827_CONFIGURATION_RESOLUTION_MASK,
>  			     FIELD_PREP(MAX31827_CONFIGURATION_RESOLUTION_MASK,
>  					idx));
> +	if (ret)
> +		return ret;
> +
> +	st->resolution =3D idx;
> =20
> -	return ret ? ret : count;
> +	return count;
>  }

[Severity: Low]
Can this leave st->resolution out of sync with the hardware when
shutdown_write() fails to restore cnv_rate?

When st->enable is true, shutdown_write() writes the new resolution bits
before restoring MAX31827_CONFIGURATION_CNV_RATE_MASK in a separate
regmap_update_bits() call.  If that restore fails, the hardware already
holds the new resolution, but the early return skips st->resolution =3D idx.

Subsequent one-shot reads in max31827_read() would then wait for the wrong
max31827_conv_times[st->resolution] delay.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219033939.4045=
643-1-linux@roeck-us.net?part=3D2
