Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849203;
	b=kN5rYAPGpa7HkqiXjSel1cD6vNIu60bX1sHXFrcbSeEjv5OON3KMJ8ceDByStknMwYE9
	 M9U6vwwxGvkS/hVxTAcWoibbQsrUn2bt2bY896CZd53R9IOfwGTtquooAtX/v7yM0f4iO
	 P6YX56sk5eIKWTxnHDrDB6tAEzQyPzo+ACAmASxvRej+f3kMln+lJWDXxw2F51jO2Hqcq
	 uOAG8gt4bT/kCtWQORtR0hWO9kt5GlCOzzpxsktGJr7114ZmgNDUoKqizYAnyrTXhnvvS
	 leJuewBX3cE/ZdTQIniIv773YH3t5sjegsV0kQYDpdbNnVdeqY4TFodM/KHPcXGNP9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SYN1Wb1qv0hpTccUooKNGUJyvwXEPV03PViZ6+f1I9U=;
	b=iot0t6xH6q3UJP1F6WiPLQko6oZAEvvV8jTR6mwp/7gk25qt4ecLn7Lk5U5ejuF2CCtF
	 gkqUZa43K8pgPek2CvrNmXXmzQIpSLgfnwoDhKFn26eZLpgx3lkoaty9Jg9qnFi93ynKW
	 pRJQEkLMnABw1Jf/vjisIQKjqUExfI6kxS1q5zznvZ5cKUzCRl8/hJO+FmcLMMaw8e7wT
	 9RxjCL0F1asiLWRzEys//fl/Ix2ezlPNAOaG+oxfQtkeZxQKqq3V/OtDxfO4u5LB6phFp
	 0UlVzbsnmo0VnTsILV/BeBhuDKo13/GG/RJpFRF7Jg/51AIrNjxd+bUXfptvv7BEkXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHIk3sVy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD18606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHIk3sVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D71421F000D9;
	Mon, 21 Dec 2026 10:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849203;
	bh=SYN1Wb1qv0hpTccUooKNGUJyvwXEPV03PViZ6+f1I9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FHIk3sVyZOG1visca2Zetn7VPSqPctxt++98WVD+x883XoLGPuVddfcjKunixxBzi
	 8e6T6nJObQlwgV8tIs8HuQb1F1mlehdw7GlTDCGR2y7TkZnQzZfnqdPKT3rQnkL/z2
	 UXTiQr04bUEoNZPfD8qmtSGjVR6Oz6+vXCVCSgLoNhVQ29C1dMw4ze5/+4IkZPR8j+
	 wgVgZH2WCBM9fNd1QUMQlsH8mEvsPlZRPr78G035A62vZPGj4uLn5tn1VJZoCAVs4a
	 eGNVL5BNi5r4cATZvOQ6cgnay4EvZcO/KPJBEqCM0NVULjc3NNFXpZh6xc3yyl8K+x
	 BtKaYFedYUjVA==
Message-ID: <sashiko-outbox-281486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/14] hwmon: (shtc1) Register temperature sensor with
 the thermal subsystem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221102225.3299763-15-killallthehumans@gmail.com>
References: <20261221102225.3299763-1-killallthehumans@gmail.com>
 <20261221102225.3299763-15-killallthehumans@gmail.com>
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
Date: Mon, 21 Dec 2026 10:33:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: missing #thermal-sensor-cells in sensirion,shtc1.yaml DT
  binding
--

commit 4d8421ba56519fc997529090ba42a032bb16ae32
Author: Darren Horrocks <killallthehumans@gmail.com>

hwmon: (shtc1) Register temperature sensor with the thermal subsystem

This commit adds HWMON_C_REGISTER_TZ to shtc1_info[] so that the hwmon
core registers the SHTC1 temperature channel with the thermal subsystem
on device tree systems.

> diff --git a/drivers/hwmon/shtc1.c b/drivers/hwmon/shtc1.c
> index 5f7d4a9ca93b8..1fc8f405a9169 100644
> --- a/drivers/hwmon/shtc1.c
> +++ b/drivers/hwmon/shtc1.c
> @@ -165,6 +165,7 @@ static umode_t shtc1_is_visible(const void *data, enu=
m hwmon_sensor_types type,
>  }
>
>  static const struct hwmon_channel_info * const shtc1_info[] =3D {
> +	HWMON_CHANNEL_INFO(chip, HWMON_C_REGISTER_TZ),

[Severity: Low]
Does Documentation/devicetree/bindings/hwmon/sensirion,shtc1.yaml also need
an update for #thermal-sensor-cells?

of_thermal_zone_find() requires #thermal-sensor-cells on the sensor DT node
to bind it to a thermal zone, but sensirion,shtc1.yaml omits that property
and sets additionalProperties: false.  As a result, any device tree adding
#thermal-sensor-cells =3D <0> to use this feature fails dtbs_check validati=
on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221102225.3299=
763-1-killallthehumans@gmail.com?part=3D14
