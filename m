Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267841;
	b=l6INk2kdW0372oRue4/cJdXpA2kVR19KIR1muOQJf4Dr8qw16Ru+o8Ut5d7sy9ihWraH
	 13BZzL+AChrq31Q9RYC6aMzODV9GjhYFPeKQp9h9lAzB9s9JRIo2u+2FAbrmqa87l42NL
	 h5w3vC7RLp/5g3sFfJ7HXTUdhJLFftPHlpHYDyem01ZVMmr2Lp8A5CsGU2+6WhlkV0MhU
	 UE8Rht95KDpBiEmAM0JMj9HaGgLimHbUDRpD1QxTxKigwcS7k03nelRgn2cRSE9nuJBYZ
	 qk0XIlgAOiLL9RjJrTtqzKJp0y0ABkJpMyPdjzu6LUe1Wy2UKUGI4x4a9SXc1ucyotA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D/Okj/46DQjEX9c4t66S1e04fHsrZVZIij6b3J4yt7k=;
	b=vuizJW33F2MI/26jW+AKJSwp6H3qflDafYHc7ilucOTdgveA+Hcvz7GIxSEQE9DRzZkI
	 e/hubHRbyzWEYpRjEnUxjzomQa1R9Sj3MAjcK3RNxaaWvUS9U++Agg9zZnpdEseQfebko
	 hB0k/OGM2ewDm6NSo6G1fqL6638PJ05LwFcIeSyiLrCrAa/TnGF+11fpsF9wTbghOMIsn
	 Cp58o5CUMEFdLONJlGal/E5LEVAbQ7chqlehTwyM/BgQyAHKWGpFP8jclr1sRuE/xdtaq
	 8VXsu3kvLvzS61nC+C6FyJG3GZURgpdORfcPfLeLIMbvA3llCucMXItUd5jmirBs8cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ez8Mupuh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1D6606A31D;
	Mon, 14 Dec 2026 17:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ez8Mupuh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D612F1F00936;
	Mon, 14 Dec 2026 17:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267841;
	bh=D/Okj/46DQjEX9c4t66S1e04fHsrZVZIij6b3J4yt7k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ez8Mupuh6P8I7vewJ3+H4+yC4c+W3YySxZGfHFpo3vpJrFjAqsByWeNEKtRo21T1h
	 6hRJkteoDD+zAaqbUKxRvw6j+tRxxmmAplmL5mK+s3w0wrtwpj8sv9JlFIzZ7Qj4+h
	 fu/QGv3SK2ChW48tALMlFjk5r0NaM3K7gNcwTGtX0Jf+7uiNAoj6jys+16QAP+RQmO
	 HlHMlUTpB48ZwPyQ2xqSVkJpO5NJEPPNsSI2nraUxVvRTWFUi4t/V+LtoVvNiFNmoz
	 XMVGLmCTLZPMyEkEC3y7bodyg26l0TopWMjDt7YxP5v2/fExSVf1rsZUIAozxPS+8N
	 qRLetweuFWthw==
Message-ID: <sashiko-outbox-269106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214165301.24998-3-cheng-yang.chou@linux.dev>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
 <20261214165301.24998-3-cheng-yang.chou@linux.dev>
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
Date: Mon, 14 Dec 2026 17:04:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: (rp1-adc) off-by-one 12-bit ADC scaling divisor in
  rp1_adc_read()
--

commit c8bbc4c5c491043a4e0f64ad7515b81fe13c52c2
Author: Stanimir Varbanov <svarbanov@suse.de>

hwmon: Add Raspberry Pi RP1 ADC driver

This commit adds a hwmon driver for the 12-bit SAR ADC and internal
temperature sensor on the Raspberry Pi RP1 I/O controller.

> diff --git a/drivers/hwmon/rp1-adc.c b/drivers/hwmon/rp1-adc.c
> new file mode 100644
> index 0000000000000..a5b315b91a4fa
> --- /dev/null
> +++ b/drivers/hwmon/rp1-adc.c
> @@ -0,0 +1,268 @@

[ ... ]

> +#define RP1_ADC_TEMP_CHAN		4
> +#define RP1_ADC_RAW_MAX			0xfff

[ ... ]

> +static int rp1_adc_read(struct rp1_adc_data *rp1, int channel, int *uv)
> +{

[ ... ]

> +	regval =3D readl(rp1->base + RP1_ADC_RESULT) & RP1_ADC_RAW_MAX;
> +	*uv =3D DIV_ROUND_CLOSEST_ULL((u64)rp1->vref_uv * regval,
> +				    RP1_ADC_RAW_MAX);

[Severity: Low]
Should rp1_adc_read() divide by 4096 (BIT(12)) instead of RP1_ADC_RAW_MAX
(0xfff)?

A 12-bit SAR ADC has 4096 quantization levels (1 LSB =3D Vref / 4096), and
the temperature formula expects raw * Vref / 4096.  Dividing by 4095
adds a +0.0244% gain error (shifting temp1_input down by ~0.1 C) and
forces a 64-bit runtime division instead of a shift.

Keeping the 12-bit result mask separate from the BIT(12) scaling divisor
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214165301.2499=
8-1-cheng-yang.chou@linux.dev?part=3D2
