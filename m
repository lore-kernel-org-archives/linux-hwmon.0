Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453740;
	b=08W8s7Husz0cGrml1ZG3T6g3zfkwdIEDlw395nDn+BJspw7mdmm+7rkf9qph2QnSKkxb
	 eY+Y7PdEbEFeMpIrXeewMcHcMXLQqFpcmpfbbl4I8bh8wNrfnbaYY4ENKoGM5CxG0uKGF
	 Wg9xFr3EQlOSLg02KVE6d6BMdjeUf2ld32pv/y/MqmIl52T5SRZh6NjSK350VDK0b7WT4
	 BtK2ZVTnXI60hlLZSuiiO1ZazR9SVaAgr7ff2w5K9UHnognChvaCwsrJtLMkmCHVmTgpn
	 k82ZzivM1FOQFNJ+EKRq0lmjcacv21XiQ4KGrtQ+GO+7xAardwi0oVl0aIpA6zhhdmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B9O/ZRjgyx6Wpj8PMt8ZoGPJXQW3nfBrL/EJ2qf8rmc=;
	b=D3bs92tQl1zb4W5LncupB2oORsWhA20p/MuxhdIwiUt8WdbyuDp/JnpPmT3WOq6NfKce
	 zjT8t8RIH9+jJ7CK2qTZFW3ESlZEbdwOc4ge8uU7yfCFQIGpJWFzx37lBCCovLXMDRler
	 ULmQXNAiEI9zQbLHe3AUUMRyUNPq77BC5QuuHRlx81tIP+Uh74H2AURCnMAbNsjBYNZht
	 7IveUYx56eq00wvU5o/ultfjKA7RF9Lk2QX0cEMC+EAzACzIBxIerLiiQbnLjUmIRg8Fu
	 /vKL0IO6bDMeqRHygKnMj9sh3kAfcQlov4aydLMe83mKKf0JBIUnKd2ktzgJuuH+h9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FS11NhVi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E8A606A698
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 20:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FS11NhVi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095A31F00936;
	Wed, 16 Dec 2026 20:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453740;
	bh=B9O/ZRjgyx6Wpj8PMt8ZoGPJXQW3nfBrL/EJ2qf8rmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FS11NhViIUMCrLJtGIjMyafptSe12oW+qXFx2dglOx36uA/nF+7n9OIMbggRzHyZp
	 cfLpdaCBwtrQOFYG3pMJtplzCz/PTjRHP12mt2DBZjDvOfTON/OKQirRGW1uDdRz8s
	 k/gO5tIRCJ7GtP1wi+nqZh19ySYmHDLYCh/uZrqLNmrd3/1pKh9VdBEwfPvunlTxJa
	 deHPsi4bVYBTfWdBtpnuwh/8A2QLKxrQFpVKeo1nqfNuWFDaj2S2XAnBPnSuxIaOW5
	 z4JuYYvqo4960wQkja0J5qIoroQDQ2w4nLc0WGkCezGLCftpCYyjek57PTE4V5xyNz
	 mY8m3HyQ326qA==
Message-ID: <sashiko-outbox-273845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] hwmon: (nct6683) Register pwm attributes through
 the hwmon core
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261216203352.18448-3-killallthehumans@gmail.com>
References: <20261216203352.18448-1-killallthehumans@gmail.com>
 <20261216203352.18448-3-killallthehumans@gmail.com>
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
Date: Wed, 16 Dec 2026 20:42:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] hwmon: nct6687dr_auto_channels_temp_read() sign-extends bit 31
  on 32-bit
- [Low] hwmon: nct6683_probe() gates curve attr group on have_pwm not
  have_curve
--

commit 6ab1d568a410bda9675ee2e8815ff917215c332c
Author: Darren Horrocks <killallthehumans@gmail.com>

hwmon: (nct6683) Register pwm attributes through the hwmon core

This commit moves pwmN, pwmN_enable and pwmN_auto_channels_temp from the
driver's custom sysfs attribute templates into the hwmon core via
hwmon_device_register_with_info(), leaving only the NCT6687D-R fan curve
points and step times in the extra attribute group.

> diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
> index 041d9cc9a866a..29a491abc38a0 100644
> --- a/drivers/hwmon/nct6683.c
> +++ b/drivers/hwmon/nct6683.c

[ ... ]

> @@ -1227,17 +1153,14 @@ static u32 nct6687dr_src_read(struct nct6683_data=
 *data, int ch)
>  	       nct6683_read16(data, reg + 2);
>  }
> =20
> -static ssize_t
> -show_pwm_auto_channels_temp(struct device *dev, struct device_attribute =
*attr,
> -			    char *buf)
> +static int nct6687dr_auto_channels_temp_read(struct nct6683_data *data,
> +					     int ch, long *val)
>  {
> -	struct sensor_device_attribute *sattr =3D to_sensor_dev_attr(attr);
> -	struct nct6683_data *data =3D dev_get_drvdata(dev);
>  	u32 src, channels =3D 0;
>  	int i;
> =20
>  	mutex_lock(&data->update_lock);
> -	src =3D nct6687dr_src_read(data, sattr->index);
> +	src =3D nct6687dr_src_read(data, ch);
>  	mutex_unlock(&data->update_lock);
> =20
>  	/* Bit n of the source register selects monitoring channel n */
> @@ -1252,7 +1175,8 @@ show_pwm_auto_channels_temp(struct device *dev, str=
uct device_attribute *attr,
>  	if (src)
>  		return -ENODATA;
> =20
> -	return sysfs_emit(buf, "%u\n", channels);
> +	*val =3D channels;
> +	return 0;
>  }

[Severity: Low]
Can assigning u32 channels to long *val emit a negative value on 32-bit
architectures?

nct6683_setup_sensors() allows up to NCT6683_NUM_REG_MON (32) temperature
channels, so bit 31 of channels can be set.  Previously
show_pwm_auto_channels_temp() formatted channels with "%u\n", whereas
hwmon_attr_show() sign-extends long val to s64 and prints "%lld\n".

On 32-bit platforms where long is 32-bit signed, a mask with bit 31 set
would be reported as a negative number (for example -2147483648 instead
of 2147483648).

[ ... ]

> @@ -1428,29 +1339,11 @@ static umode_t nct6683_pwm_is_visible(struct kobj=
ect *kobj,
>  	struct device *dev =3D kobj_to_dev(kobj);
>  	struct nct6683_data *data =3D dev_get_drvdata(dev);
>  	int pwm =3D index / NCT6683_PWM_TEMPLATES;	/* pwm index */
> -	int nr =3D index % NCT6683_PWM_TEMPLATES;		/* attribute index */
> =20
> -	if (!(data->have_pwm & (1 << pwm)))
> +	if (!(data->have_pwm & BIT(pwm)) || !(data->have_curve & BIT(pwm)))
>  		return 0;
> =20
> -	if (nr >=3D 2) {	/* fan curve */
> -		if (!(data->have_curve & BIT(pwm)))
> -			return 0;
> -		if (nr =3D=3D 2)	/* pwm_auto_channels_temp */
> -			return (data->src_writable & BIT(pwm)) ? attr->mode : 0444;
> -		return (data->curve_writable & BIT(pwm)) ? attr->mode : 0444;
> -	}
> -
> -	if (data->have_fan_ctrl & BIT(pwm))
> -		return attr->mode | 0200;
> -
> -	if (nr =3D=3D 1)	/* pwm_enable */
> -		return 0;
> -
> -	if (data->customer_id =3D=3D NCT6683_CUSTOMER_ID_MITAC)
> -		return attr->mode | S_IWUSR;
> -
> -	return attr->mode;
> +	return (data->curve_writable & BIT(pwm)) ? attr->mode : 0444;
>  }

[Severity: Low]
Should nct6683_probe() now gate nct6683_pwm_template_group on
data->have_curve instead of data->have_pwm?

Now that every attribute left in nct6683_pwm_template_group is hidden
unless data->have_curve has the channel bit set, nct6683_probe() still
sizes and registers the group based on data->have_pwm:

drivers/hwmon/nct6683.c:nct6683_probe() {
	...
	if (data->have_pwm) {
		group =3D nct6683_create_attr_group(dev,
						  &nct6683_pwm_template_group,
						  fls(data->have_pwm));
		if (IS_ERR(group))
			return PTR_ERR(group);
		data->groups[groups++] =3D group;
	}
	...
}

On boards without NCT6687D-R fan curves, this allocates persistent devm
memory for 16 template attributes per PWM channel and registers an
entirely hidden attribute group.  Checking data->have_curve and passing
fls(data->have_curve) would avoid the unused allocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216203352.1844=
8-1-killallthehumans@gmail.com?part=3D2
