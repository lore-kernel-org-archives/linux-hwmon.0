Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653342;
	b=r4MwvQUGqDdhuA9jDKK3xvVshz1Q24qDx1IfqQmwwE0CBjYDz/nPcwiizN6LPjBazcfS
	 ClA/V08+GpvCdfgfxbIX9AdyMLgxcUoTSPU11LfhQnl3t/SpTCRFaOj0P8tGtX7tBtlJY
	 fcC7wD+Ak8P4p+EzNHrN47AwxMqvPy5k75tg1LYbKyFzjttt9Va0vm9NX1VixX7O4CmlK
	 FOPbjHIo58WkAXSsGGvrAgpXTnv3fX0UJM3hwEfLnH3+9lPYhThj8STClcrbkLmnLRRM7
	 1IcbWmBnoMl3dBALCklW4tKvoF8jrqd4oh/elIP+IyHTqS8JmpsBunKBbyGggBzmtEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653342;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=vBRmj/j9PauYTCbPNV7xIcR1xoh7vn73IqCz91EpUF4=;
	b=LenOmrxIFMzJ91Uqm/epEUkLioc5NrDHuvERgFhaviS4wHaBGHdIRYCsM+cC5PayiSX+
	 iEmQ7/sDm8Rd8Dm3KfSYh2ssdzkgfDA6xURLfi+W2DjY6kCHGDNvC7H/dvOesG+qL6qnB
	 1KkOUNtPQdsfiHICyqXRvj32HNx2Vqgq+q0M9JI8omtx2lmgZMj5LhBQyt7L9wpKKvmVE
	 H1SNcKjtRsDMUAV+R2c3x9+gAX62hwueZn+yWIqNokQ2SUcHMt13qF9Uc//pI690eZxgX
	 MY74DsvtNox0vVB2fac1+vmQNKK/nlSwjwKoEMuwbhNl3zo1Q1DTZGJkb0GbRHJQ+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=H5SaVjCZ;
	arc=none smtp.remote-ip=212.27.42.1
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF513606A31F;
	Mon,  7 Dec 2026 14:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF513606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=H5SaVjCZ
Received: from L30177.local (unknown [213.36.132.10])
	(Authenticated sender: vjardin@free.fr)
	by smtp1-g21.free.fr (Postfix) with ESMTPSA id F140FB0054E;
	Mon,  7 Dec 2026 15:21:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796653332;
	bh=iaor0DSltC0wI1AJkDiC0b/oMP6EuVcdRFV6jMNZQ7o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H5SaVjCZSUsj2n5nPrU0SXVA2MTdZtSi34UsNXY4KmDTkbGKNiHPlvV/9xuOUBwGz
	 KfHkJodT7qKaZmoLY4mkbf1rfWFRhl0rH5H5xJJn9fThjF1uO2rFnL1lO46CMr5Tzp
	 Lm3Gcbb1ZL6E3FFqEcchguH7jbWNfYhFHlJ8jP+qjtFqzHdyRqq0BmfoWgV1MPmavE
	 O3MMNw8x0csEpY0Htog4fQ3IxP5SvaxWl/zisFSLLAf9A1SU91PK5HstHBQACrxfmN
	 m3Rf9FW0m5ddkHSYezFvrT6Dq8ynx+DOYh7nuKNOZzgqigKKSsivADkt2+rASRgf2k
	 +cqSONExSFpNQ==
Date: Mon, 7 Dec 2026 15:21:57 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Wensheng Wang <wenswang@yeah.net>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	linux@roeck-us.net, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] hwmon: add MPQ8746 driver
Message-ID: <axbBBe9pDFuN5ndu@L30177.local>
References: <20261207084012.1430605-1-wenswang@yeah.net>
 <20261207084202.1430938-1-wenswang@yeah.net>
 <20261207084202.1430938-2-wenswang@yeah.net>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207084202.1430938-2-wenswang@yeah.net>

Hi,

On Mon, Dec 07, 2026 at 04:42:02PM +0800, wenswang@yeah.net wrote:
> +#define MPQ8746_VIN_OV_UINT	8
> +#define MPQ8746_IOUT_OC_UINT	16

typo: _UNIT instead of _UINT ?

[...]

> +	if (FIELD_GET(GENMASK(6, 5), ret))
> +		data->vout_scale = 100;
> +	else
> +		data->vout_scale = 125;

Is the register map of the MPQ8746 the one of the MPQ8785 ?

The VIN, IOUT and temperature coefficients give the same 25mV, 62.5mA
and 1C per LSB as mpq8785_info, and these two VOUT scales are the ones
mpq8785_identify() selects. The MPQ8785 datasheet also has
VIN_OV_*_LIMIT at 200mV per LSB and IOUT_OC_*_LIMIT at 1A per LSB, the
8 and 16 factors used here.

If so, could the MPQ8746 be a new entry of mpq8785.c instead of a new
driver ?

[...]

> +static struct pmbus_driver_info mpq8746_info = {

It is only copied into data->info in mpq8746_probe(): could it be const-ified ?

Thank you,
  Vincent
