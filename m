Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853807;
	b=Q/4M4P5ilkBe9LCGIv/X+mRkma6B4h0EzgS1vI08wI4fgfPnvPGXsX8gHxaK2ZPcbVva
	 pgG+fxD2UYotprPcy5PELmAZ37fKDZcfMPsZhTkwc5v4dAzDFHqu4FZvSOFIDMy3lsK0C
	 dOs4AN1SoHCHJkgP7fXrNE3VYACDy6OnZmFJpVeeo7iyQ/47YvpGdsVP9k9loHZmhgPAr
	 i8nit/8RRA2/mxgfx9murJQpF+7phBwxe8YBSsHHhJ3+Vcw61FDTruqMeeO9TGZV4a7kE
	 y/ZmAFwn2S6NlFop+S396XIyLWMstmrB1yIZRYirBd4jfHToxHnhpF+pFruuhoFz/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853807;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sZRmfC/WIsYW47e3oRzhtRpyVXWbRwQ8Ik04gOUbgh4=;
	b=zOOUtDdXNJTdKWAQHD/sgqv4sg/dvJBSWOqKqLRS0x1S479gAYm2fdRYPpk6S/a6jDKc
	 LwEfG9TKeLw7sO/c9YDSZY9o2pVPfXidXSBi7eF60Gj518fMtShGTaHywP1LTpVojGtzN
	 w4Y7ldd5LolYNCEDJqswoP7CmlJ7YFZLXc5K4aOoxAvWqWsjqTK3P/E1Nei/O5utWCST3
	 z4ac71Qa4AZAhVsba0lIiPPPrj/LEYWSxaQ4Ux3QjayvVyEIWWQgYbgnXedRwiqpeabaT
	 oDcFrrxeW3tgcRgUP0XFUoCLsgZy1JzZPHNGIwqLuoQonRdEQysd9x93Q3wZTWkvDoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+392Oao;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40ACF606A31A;
	Wed,  9 Dec 2026 22:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+392Oao
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3409C1F0092B;
	Wed,  9 Dec 2026 22:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796853807;
	bh=sZRmfC/WIsYW47e3oRzhtRpyVXWbRwQ8Ik04gOUbgh4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=j+392Oaor5vXxvZFcHj7xgG38kn8MfzqDJqhszGLEQjInE2M5QImd9bjEvLPq7w23
	 jsnM5G9QRSenjFm3MlXPQPAJeagP9RGgghDctn/W1ivWmiRt/FG//Mv4s6y8giiFmu
	 w5V/wwBqtioPbqU73+w8IqHQRSuqRPKIjrngKOUFEWXaw9oURGCgH10fF6xxCgFNys
	 z0pzKWHAaRk5JAYo/7IYBFKPm/wVJlFLsBuPyk6XsIVtARr7RrionZamehjALkYwvw
	 urSYdp9MbaDpACftNzpr7rm/AP4ihmWUEfq8Q8/GgxiHZ+tFvDRCAqJ+x1ofiNlTEG
	 expd7QBaS9inw==
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
From: Mark Brown <broonie@kernel.org>
To: Michiel van Beers <michielvanbeers@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Andreas Kemnade <andreas@kemnade.info>, 
 Pablo Mazzini <pmazzini@gmail.com>
In-Reply-To: <20261209-max17135-v2-2-83c7d4e04dba@gmail.com>
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com>
Date: Wed, 09 Dec 2026 22:03:18 +0000
Message-Id: <179685379814.65207.2456386783788588697.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2454; i=broonie@kernel.org;
 h=from:subject:message-id; bh=tmkjJqWfivRpLhaBGm2vsSUlIlZHvQBimuC9j43HWrA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlL6gJTGc8f/xvWv/eGu6kiUHH9M5+Zi9XkdioGF0WF
 fjeqUqio5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABP53sXI0Chcufl/WK/rx7gQ
 Lltzo3iR3ptLGrfayZkZaH4p+GfIwMjwxOJnZqG65TXTN9+kpL/sb5rifXtL6dXbZ8uesiQ5zSx
 jBQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Add a driver for the MAX17135 E-paper display PMIC.
> 
> The display rails POS, NEG, GVDD and GVEE share one enable and one power
> good signal, so implement them as a single regulator, vposneg. VCOM is a
> second regulator, supplied by vposneg.

> @@ -0,0 +1,646 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Maxim MAX17135 power management IC for E-paper displays
> + *
> + * Copyright (C) 2026 Michiel van Beers
> + *
> + * Datasheet:
> + * https://www.analog.com/media/en/technical-documentation/data-sheets/MAX17135.pdf
> + */

Please keep the entire comment block C++ so it looks consistent.

> +static int max17135_vcom_enable(struct regulator_dev *rdev)
> +{
> +	struct max17135 *ddata = rdev_get_drvdata(rdev);
> +
> +	/* VCOM is panel specific; a default value is not calibrated. */
> +	if (!ddata->vcom_programmed && !ddata->vcom_calibrated) {
> +		dev_err(ddata->dev, "VCOM is not calibrated\n");
> +		return -EINVAL;

Should be -ENODATA (see set_machine_constraints()).

> +	ddata->pok_gpio = devm_gpiod_get(dev, "pwr-good", GPIOD_IN);
> +	if (IS_ERR(ddata->pok_gpio))
> +		return dev_err_probe(dev, PTR_ERR(ddata->pok_gpio),
> +				     "failed to get pwr-good gpio\n");

This suggests that there should be a dependency on GPIOLIB (with an ||
COMPILE_TEST for coverage).

> +	/* Start with everything off, also after a warm reboot. */
> +	ret = regmap_update_bits(ddata->regmap, MAX17135_REG_ENABLE,
> +				 MAX17135_ENABLE_EN | MAX17135_ENABLE_CEN, 0);

The regulator API rule is to leave the hardware untouched unless given
explicit permission to change it by machine constraints, why are we
deviating here?

> +static int max17135_resume(struct device *dev)
> +{
> +	struct max17135 *ddata = dev_get_drvdata(dev);
> +	int ret;
> +
> +	/* The chip reloads its NVM presets if it lost power. */
> +	ret = max17135_write_delays(ddata);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_update_bits(ddata->regmap, MAX17135_REG_DVR, 0xff,
> +				 ddata->vcom_sel);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_clear_bits(ddata->regmap, MAX17135_REG_CONFIG,
> +				 MAX17135_CONFIG_SHUTDOWN);
> +}

I see that we do not have a register cache or otherwise restore most of
the state (eg, enable).  This will go badly if the device lost power
over suspend, we'll have software state out of sync with hardware state.

-- 
Mark Brown <broonie@kernel.org>
