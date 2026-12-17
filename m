Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521186;
	b=5I2qDex3y5IccZUEEOLgEiYvaEjeKlRLyiqPlxeQ3gRcKvuF18bE1hbrkhoc40218nmr
	 Tusn9dP9FTfzS+9Of9Xu++M6AxUlwZd9gy8q4OjNlgYJc1KvQe5Mu3pawdMNzz93KnJnX
	 +MX+tlMakGkuZXoqf6ZXwHvnliVffh+x20d6n0PTW0BRnI17ISSQz1WsAdX0Ola7yqu1I
	 I9lAOSIxhLBcesY+SZ/y3QOdtQFtEXGkf5kzDo8uPwnr4jSbNkYZCO9cLUWnRsPimbwVp
	 SLFPb43FVOtCjA091pqfQpqaMHQhj4wTgqh9eoSWi4VxwBjTF2jIN2S7ZkD5w2C9TBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521186;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zzRDOpVNmToC+JKx9abnIfXMMZNuX+zNjxaBjmXpaxg=;
	b=pujYBeeuaNUi71O/XyCNa64z7QVV/MdSV/KqQlEU4ZRr7RTBM7ibYkZDFIzlfbS/nDb4
	 GCY1TYeXqtcb3MW585YYl7s9H3vuYu9r4jRCaL6avgm3jWuLebYs2F/94bphHP/QzbhYU
	 wQrNRer4RLUiDXEWYqfa1WVEar2pyVmoWaimnz1j4WdlorsNSAZFywSHy1gvk0hho4qLk
	 CdcjQ9yElKWEYQIQHSYLyInMTgFjlBtk8wwsk464kvhq4y8Uffp+yc4pHyGUmoz9LEjje
	 4qRwhY5ghySPNwFapcgcVtSVmQAJ4CiF695qDfDLkRtBW9+Uta43JRPdWfVkLY+NxzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxuHI+Gl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B52606A31D;
	Thu, 17 Dec 2026 15:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxuHI+Gl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78A931F000DA;
	Thu, 17 Dec 2026 15:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521185;
	bh=zzRDOpVNmToC+JKx9abnIfXMMZNuX+zNjxaBjmXpaxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GxuHI+GlF++5Y3hmVXl7gXbIerjOR6Yeb2Bft3LnWip7pynaAXD1/f2kBIu3fzTmg
	 ylundCQHevW9aR+LSNyly8EZ60CYGkfqFvPyKCxw50/AT03K/aqGuDAusgEKMBCBDb
	 Tjo1jVrrr31uUldAeQMYQ9k1ENqrvSZKcukwZwYIjme9fHWc3leJejDX3obNE8CuEp
	 H0m8RsMks3xTYC3Cbs0IBnoRIXujpmd+iw1z/jEbaxnmbUz7cZ/0uBBTvJU7T1AZTt
	 sho0nJJ+LHyeOedL+lt/V7RsdSKdAXGMGm2f5hi0p2tGr9R+xOOknZ9yrNSCKeIwrc
	 2ebDB076AtvPg==
Message-ID: <sashiko-outbox-275567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] hwmon: (ds1621) wait for nonvolatile writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-ds1621-v1-v3-4-f56f685d27f4@qq.com>
References: <20261217-ds1621-v1-v3-0-f56f685d27f4@qq.com>
 <20261217-ds1621-v1-v3-4-f56f685d27f4@qq.com>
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
Date: Thu, 17 Dec 2026 15:26:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: ds1621_init_client() and write paths skip pre-write NVB
  wait
--

commit d00dfddfc72eb3b458c418ede0263660194998e1
Author: Miao Tianzhong <3514767322@qq.com>

hwmon: (ds1621) wait for nonvolatile writes

This commit adds ds1621_wait_nvb() to poll the NVB bit after nonvolatile
register writes in ds1621_init_client(), temp_store(),
ds1621_read_alarm_flags(), and update_interval_store().

> diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
> index 0af860545886a..a993ac7b6e438 100644
> --- a/drivers/hwmon/ds1621.c
> +++ b/drivers/hwmon/ds1621.c

[ ... ]

> @@ -137,6 +138,26 @@ static inline u16 DS1621_TEMP_TO_REG(long temp, u8 z=
bits)
>  	return temp;
>  }
> =20
> +static int ds1621_wait_nvb(struct ds1621_data *data)
> +{
> +	struct i2c_client *client =3D data->client;
> +	int i, conf;
> +
> +	if (data->kind =3D=3D ds1721)
> +		return 0;
> +
> +	for (i =3D 0; i < 20; i++) {
> +		conf =3D i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
> +		if (conf < 0)
> +			return conf;
> +		if (!(conf & DS1621_REG_CONFIG_NVB))
> +			return 0;
> +		usleep_range(1000, 1500);
> +	}
> +
> +	return -ETIMEDOUT;
> +}
> +
>  static int ds1621_init_client(struct ds1621_data *data,
>  			      struct i2c_client *client)
>  {
> @@ -161,6 +182,9 @@ static int ds1621_init_client(struct ds1621_data *dat=
a,
>  						new_conf);
>  		if (err)
>  			return err;
> +		err =3D ds1621_wait_nvb(data);
> +		if (err)
> +			return err;
>  	}

[Severity: Low]
Should the nonvolatile write paths also wait for DS1621_REG_CONFIG_NVB to
clear before issuing a write?

In ds1621_init_client(), if a bootloader or prior bind started an EEPROM
write within the last 10 ms, NVB can already be set.  Writing new_conf
immediately can drop the update while ds1621_wait_nvb() returns 0 once the
earlier write finishes, leaving the chip misconfigured.

The same can happen at runtime if ds1621_wait_nvb() exits early on a
transient I2C read error while an EEPROM write is still active: the next
temp_store(), ds1621_read_alarm_flags(), or update_interval_store() writes
without waiting for NVB first and can lose its write.

Waiting for NVB before nonvolatile writes (or checking
DS1621_REG_CONFIG_NVB when DS1621_REG_CONF was already read) would close
both gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-ds1621-v1-=
v3-0-f56f685d27f4@qq.com?part=3D4
