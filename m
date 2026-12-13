Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183246;
	b=opBgU4cQC/gHeAAtjLzaTU2cJ0dzjurEZmngFt0NOPrUBQr2ewv2a3qEDqMPIc8DrBrX
	 UVuXkhQLyi6rI1DKRPuMMQfPQ3eCxyK8jm0vuUHSt04orBXY+pTrQKRI4pAjqP5jzlHbC
	 bp0clwc0k4Dnidmpe4PaMXe98NC4ZU5cXNfT5SOv5wInXL6JaLqiI60FIf5eVTL8+c8pV
	 2/l3PpYgbr2MrKFZkynE6lW0UAqAovye1XGv96woz1YWUrY0AYXVyjUnQ5/retAsKuh+U
	 lfYD781sG56VbpEus/gzxnLQ5s2TWlpuX2H5ANK73raYgTKEoj5/IVBEtgcdkRdiGdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183246;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ac5nHd3zc342K2UmK2Ib0xgi6rwmlaJwA+BGUzasUuI=;
	b=5Qam81qPe5M7HxR+bvhTSerK6YPjLjKGodayUBydVLje04tWKIiiRdacmSIj6Gaq02hw
	 L3M7kdnNvTY7rJxcf633G4391F4q6t//S6gXDuAJGD67Eqnsd7Vbevtb8mmjhs84Fppqv
	 TIb4Be3RId4h+OSSNEJ4H20d3ts3Yqj3BEOw+q6EyezU8f+ojjnM30MsWfQ2pjuqaD3VI
	 LuSs8ByqhmMLl7AYVhe+RIkvHQnAQw5ZXcXvvsL2p7DqNh35RUV4wXxf605MH7M50pk35
	 1DDviiC1DIixFZo3gR+qA0IAHnOEH51DgmdZnjCNuN9BmXdosqdqUedlpk8XlxZgb4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WK3TJa83;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1132F606A31D;
	Sun, 13 Dec 2026 17:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WK3TJa83
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE2521F00936;
	Sun, 13 Dec 2026 17:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183245;
	bh=Ac5nHd3zc342K2UmK2Ib0xgi6rwmlaJwA+BGUzasUuI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WK3TJa83y5SA0JIKYf9rcPkriIN5TFfc80wnEDjjTJuRWR4VwzjcM3FzRWPlyRvQ9
	 CSmKp2s4gPiWLmsZuaVRek9xHW1+H1L+o/6yvlgg8KdS+8fi7W2F1zrjR23Q0eC5dG
	 MkEwbBB5LH0ck55PO6iWfjdk71N51xMHyety183dHDX4hGh+O0ECeau4/5sjd+mX0B
	 bSpYlkyx1mbZoX9dgJt69bpbconb/NrTBUTFEPMxJGFmo34kmBIbOMqH3l8keGYs0L
	 Nr8BVbN+3H1xaKv0pjm7apAobw37du77kiFS6Otpz7+jCI1ZiDytmrJkKU1uByfojV
	 CI+9O63GTkd+g==
Message-ID: <sashiko-outbox-267092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213171954.86438-1-cheng-yang.chou@linux.dev>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-1-cheng-yang.chou@linux.dev>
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
Date: Sun, 13 Dec 2026 17:34:03 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] hwmon: rp1-adc: precision loss from integer mV truncation in
  rp1_adc_read()
- [Medium] hwmon: rp1-adc: missing RP1_ADC_CS_READY wait in hw_init()
  and read()
- [Low] hwmon: rp1-adc: missing ADC and temp sensor disable on suspend
  and teardown
- [Low] hwmon: rp1-adc: use pm_sleep_ptr() instead of pm_ptr() for
  rp1_adc_pm_ops
--

commit e76205717117c771a43ece61b38edb92b92b6b21
Author: Stanimir Varbanov <svarbanov@suse.de>

hwmon: Add Raspberry Pi RP1 ADC driver

This commit adds a hwmon driver for the 12-bit SAR ADC and internal
temperature sensor in the Raspberry Pi RP1 I/O controller, along with its
Kconfig/Makefile wiring, documentation, and MAINTAINERS entries.

> diff --git a/drivers/hwmon/rp1-adc.c b/drivers/hwmon/rp1-adc.c
> new file mode 100644
> index 0000000000000..251d8ef968d1e
> --- /dev/null
> +++ b/drivers/hwmon/rp1-adc.c
> @@ -0,0 +1,243 @@

[ ... ]

> +static int rp1_adc_read(struct rp1_adc_data *rp1, int channel, int *mv)
> +{
> +	u32 regval;
> +	int ret;
> +
> +	writel(RP1_ADC_CS_AINSEL_MASK << RP1_ADC_CS_AINSEL_SHIFT,
> +	       rp1->base + RP1_ADC_RWTYPE_CLR + RP1_ADC_CS);
> +	writel(channel << RP1_ADC_CS_AINSEL_SHIFT,
> +	       rp1->base + RP1_ADC_RWTYPE_SET + RP1_ADC_CS);
> +	writel(RP1_ADC_CS_START_ONCE,
> +	       rp1->base + RP1_ADC_RWTYPE_SET + RP1_ADC_CS);
> +
> +	ret =3D readl_poll_timeout(rp1->base + RP1_ADC_CS, regval,
> +				 regval & RP1_ADC_CS_READY, 10, 1000);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Should rp1_adc_read() and rp1_adc_hw_init() wait for RP1_ADC_CS_READY
before starting a conversion?

rp1_adc_hw_init() enables the block and returns without polling
RP1_ADC_CS_READY, and rp1_adc_read() reprograms AINSEL and asserts
RP1_ADC_CS_START_ONCE without checking that the ADC is idle.  If a read
runs right after probe or resume, or after an earlier read timed out while
a conversion was still in flight, START_ONCE can be ignored or disturb the
active conversion, causing rp1_adc_read() to return a stale or
wrong-channel reading from RP1_ADC_RESULT.

Polling RP1_ADC_CS_READY in rp1_adc_hw_init() (propagating any timeout
from probe and resume) and before programming AINSEL in rp1_adc_read()
would ensure the ADC is ready before each conversion.

[ ... ]

> +	regval =3D readl(rp1->base + RP1_ADC_RESULT);
> +	*mv =3D rp1->vref_mv * regval / RP1_ADC_RAW_MAX;
> +
> +	return 0;
> +}
> +
> +static int rp1_adc_read_temp(struct rp1_adc_data *rp1, long *val)
> +{
> +	int ret, mv;
> +
> +	writel(RP1_ADC_CS_TS_EN, rp1->base + RP1_ADC_RWTYPE_SET + RP1_ADC_CS);
> +
> +	ret =3D rp1_adc_read(rp1, RP1_ADC_TEMP_CHAN, &mv);
> +	if (ret)
> +		return ret;
> +
> +	/* T =3D 27 - (ADC_voltage - 0.706)/0.001721 */
> +	*val =3D 27000 - DIV_S64_ROUND_CLOSEST((s64)(mv - 706) * 1000000, 1721);
> +
> +	return 0;
> +}

[Severity: Medium]
Does truncating the ADC result to integer millivolts in rp1_adc_read()
introduce avoidable error in temp1_input and in[0-3]_input?

Because the temperature sensor slope is -1.721 mV/C, up to 1 mV of
downward truncation becomes up to +581 mC of upward bias on temp1_input.
At 3.3 V vref, 1 ADC LSB is 0.806 mV, so adjacent 12-bit codes collapse to
the same millivolt value (for example, raw codes 875 and 876 both truncate
to 705 mV and report 27581 mC instead of 27507 mC and 27038 mC).

Keeping vref in microvolts from devm_regulator_get_enable_read_voltage()
in rp1_adc_probe() and scaling in microvolts with 64-bit rounded division
would preserve the full 12-bit resolution for temperature and remove the
downward bias on voltage inputs.

[ ... ]

> +	rp1_adc_hw_init(rp1);
> +
> +	hwmon =3D devm_hwmon_device_register_with_info(dev, "rp1_adc", rp1,
> +						     &rp1_adc_chip_info, NULL);
> +	return PTR_ERR_OR_ZERO(hwmon);
> +}
> +
> +static int rp1_adc_suspend(struct device *dev)
> +{
> +	struct rp1_adc_data *rp1 =3D dev_get_drvdata(dev);
> +
> +	clk_disable_unprepare(rp1->clk);
> +
> +	return 0;
> +}

[Severity: Low]
Should RP1_ADC_CS_EN and RP1_ADC_CS_TS_EN be cleared on teardown and
suspend?

rp1_adc_probe() enables the ADC block via rp1_adc_hw_init() without
registering a devm cleanup action, and rp1_adc_read_temp() sets
RP1_ADC_CS_TS_EN without ever clearing it.  In rp1_adc_suspend(), gating
rp1->clk without first clearing RP1_ADC_CS leaves the analog ADC and
temperature sensor bias circuitry powered when RP1 is not powered off, and
the same happens on driver unbind or if hwmon registration fails.

Registering a devm_add_action_or_reset() callback right after
rp1_adc_hw_init() to write 0 to RP1_ADC_CS, and clearing RP1_ADC_CS in
rp1_adc_suspend() before disabling the clock, would power down the analog
block cleanly.

[ ... ]

> +static DEFINE_SIMPLE_DEV_PM_OPS(rp1_adc_pm_ops, rp1_adc_suspend, rp1_adc=
_resume);

[ ... ]

> +static struct platform_driver rp1_adc_driver =3D {
> +	.probe =3D rp1_adc_probe,
> +	.driver =3D {
> +		.name =3D "rp1-adc",
> +		.of_match_table =3D rp1_adc_match_table,
> +		.pm =3D pm_ptr(&rp1_adc_pm_ops),
> +	},
> +};

[Severity: Low]
Should this use pm_sleep_ptr(&rp1_adc_pm_ops) instead of pm_ptr()?

DEFINE_SIMPLE_DEV_PM_OPS() only populates system sleep callbacks gated on
CONFIG_PM_SLEEP, so with CONFIG_PM=3Dy and CONFIG_PM_SLEEP=3Dn, pm_ptr() ke=
eps
an all-NULL rp1_adc_pm_ops struct referenced and prevents dead-code
elimination.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213171445.8591=
0-1-cheng-yang.chou@linux.dev?part=3D2
