Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239004;
	b=PXcu1wZUaqTo94V+/wDX4AwGqLjp9t1cmyFDKQnbt1vRS77xUiLG7uBQVahzDXYmIaoc
	 pk/DjXyU8pJPL6C6IODIQkbhgMJfe82YCxHkM1aJfCvy3nUe4FGjLmxCe2K4ZsjIkUX5z
	 AzeOXlX1y2VJNsSjny2qYylv5CLyRJ2b6XHUQ0/fWG7xDE3Cr4Q8n35ZGOIXgUW/96lvT
	 z9hO0hgVf5N0pk1BVCFqpCPrSqWcZD/Oy/XYzjhM258Gnb5BAalAqsi/d9UdpJ4lTqCfd
	 yIJ0RZXNSoqX+EUd4VP4dN5dI3m4ld/ED94q3e7zMmz97EeGsc5Z8T1UbzwElFdsxOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239004;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fD4suG9oWa/AcRdKfJgdGM5zEUV67LtPVp1qkWDppyQ=;
	b=QIiA51kHVPtOoacRjxv7KqnAr5ARUP+2neAB1CVO85dbc7/eB5OdbPEeoD8h0Nsv6OBk
	 oHEOyq1ZqmLJch4mPMxoZwCrtWQac/ZkfCNrh7KoSYbZkJinZGr1qvZ/5QdqV6FNQuncg
	 A6D5H4FrHQklC5cfC8VxuixzNAlwxFSWMsgDvXB0ik9lCAj6bNK3M956wkjP34c3MkVY+
	 6SBt/o+E2wNwIidYLASg9ZQ4AngiA1lxEFgpBzn0JhMV3dhEWDxWZIHpegbIk6CfbXI8t
	 MtRSlvG1Sk4lhJcY1hq45qnNfIoHURFoG3UCyBBAFCwPb5NtDFXVeRnYqPirEHeUSYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vYIwqbD2;
	arc=none smtp.remote-ip=95.215.58.243
Received: from mta1.migadu.com (out-243.mta1.migadu.com [95.215.58.243])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FA5606A327
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 09:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59FA5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vYIwqbD2
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fKiSXFK7+JOOro+nc99jz8SHU7xbFu2XFBt7nP8GuQg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797239001; v=1; x=1797843801;
 b=vYIwqbD2prX69ZX3qSMsTnxhKDM82ELIYJ8TTKp7z9AplF7xz647APh8X4BEamiXS2DMbw9/
 W+ds8DzAk/PdVGzwcfbJosTw1vkLIyRKvPRH0eagGIjdogB2Z4IbU8Vm631YnHdOa00qtDmKv3k
 VcdnxObMKTTuj3sSBrDOpaCA=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 024b5006e77e2c52;
	Mon, 14 Dec 2026 09:03:21 +0000
X-Mizu-Trace-ID: 024b5006e77e2c52
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 17:03:10 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <20261214164925.b452@ccyhp.duckdns.org>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-1-cheng-yang.chou@linux.dev>
 <sashiko-outbox-267092@kernel.org>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-267092@kernel.org>

Hi sashiko-bot,

On Sun, Dec 13, 2026 at 05:34:03PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] hwmon: rp1-adc: precision loss from integer mV truncation in
>   rp1_adc_read()
> - [Medium] hwmon: rp1-adc: missing RP1_ADC_CS_READY wait in hw_init()
>   and read()
> - [Low] hwmon: rp1-adc: missing ADC and temp sensor disable on suspend
>   and teardown
> - [Low] hwmon: rp1-adc: use pm_sleep_ptr() instead of pm_ptr() for
>   rp1_adc_pm_ops
> --
> 
> commit e76205717117c771a43ece61b38edb92b92b6b21
> Author: Stanimir Varbanov <svarbanov@suse.de>
> 
> hwmon: Add Raspberry Pi RP1 ADC driver
> 
> This commit adds a hwmon driver for the 12-bit SAR ADC and internal
> temperature sensor in the Raspberry Pi RP1 I/O controller, along with its
> Kconfig/Makefile wiring, documentation, and MAINTAINERS entries.
> 
> > diff --git a/drivers/hwmon/rp1-adc.c b/drivers/hwmon/rp1-adc.c
> > new file mode 100644
> > index 0000000000000..251d8ef968d1e
> > --- /dev/null
> > +++ b/drivers/hwmon/rp1-adc.c
> > @@ -0,0 +1,243 @@
> 
> [ ... ]
> 
> > +static int rp1_adc_read(struct rp1_adc_data *rp1, int channel, int *mv)
> > +{
> > +	u32 regval;
> > +	int ret;
> > +
> > +	writel(RP1_ADC_CS_AINSEL_MASK << RP1_ADC_CS_AINSEL_SHIFT,
> > +	       rp1->base + RP1_ADC_RWTYPE_CLR + RP1_ADC_CS);
> > +	writel(channel << RP1_ADC_CS_AINSEL_SHIFT,
> > +	       rp1->base + RP1_ADC_RWTYPE_SET + RP1_ADC_CS);
> > +	writel(RP1_ADC_CS_START_ONCE,
> > +	       rp1->base + RP1_ADC_RWTYPE_SET + RP1_ADC_CS);
> > +
> > +	ret = readl_poll_timeout(rp1->base + RP1_ADC_CS, regval,
> > +				 regval & RP1_ADC_CS_READY, 10, 1000);
> > +	if (ret)
> > +		return ret;
> 
> [Severity: Medium]
> Should rp1_adc_read() and rp1_adc_hw_init() wait for RP1_ADC_CS_READY
> before starting a conversion?
> 
> rp1_adc_hw_init() enables the block and returns without polling
> RP1_ADC_CS_READY, and rp1_adc_read() reprograms AINSEL and asserts
> RP1_ADC_CS_START_ONCE without checking that the ADC is idle.  If a read
> runs right after probe or resume, or after an earlier read timed out while
> a conversion was still in flight, START_ONCE can be ignored or disturb the
> active conversion, causing rp1_adc_read() to return a stale or
> wrong-channel reading from RP1_ADC_RESULT.
> 
> Polling RP1_ADC_CS_READY in rp1_adc_hw_init() (propagating any timeout
> from probe and resume) and before programming AINSEL in rp1_adc_read()
> would ensure the ADC is ready before each conversion.

The RP2040 ADC has the same registers, and its datasheet [1] (4.9.2)
says READY goes high a few cycles after CS.EN is set. v3 will poll it
once in rp1_adc_hw_init() and return the timeout from probe and resume.

But rp1_adc_read() does not need it. Every read ends with READY set, and
a conversion takes about 2 us, so READY is only low at the start of a 
read if the ADC is stuck.

[1] https://datasheets.raspberrypi.com/rp2040/rp2040-datasheet.pdf

> 
> [ ... ]
> 
> > +	regval = readl(rp1->base + RP1_ADC_RESULT);
> > +	*mv = rp1->vref_mv * regval / RP1_ADC_RAW_MAX;
> > +
> > +	return 0;
> > +}
> > +
> > +static int rp1_adc_read_temp(struct rp1_adc_data *rp1, long *val)
> > +{
> > +	int ret, mv;
> > +
> > +	writel(RP1_ADC_CS_TS_EN, rp1->base + RP1_ADC_RWTYPE_SET + RP1_ADC_CS);
> > +
> > +	ret = rp1_adc_read(rp1, RP1_ADC_TEMP_CHAN, &mv);
> > +	if (ret)
> > +		return ret;
> > +
> > +	/* T = 27 - (ADC_voltage - 0.706)/0.001721 */
> > +	*val = 27000 - DIV_S64_ROUND_CLOSEST((s64)(mv - 706) * 1000000, 1721);
> > +
> > +	return 0;
> > +}
> 
> [Severity: Medium]
> Does truncating the ADC result to integer millivolts in rp1_adc_read()
> introduce avoidable error in temp1_input and in[0-3]_input?
> 
> Because the temperature sensor slope is -1.721 mV/C, up to 1 mV of
> downward truncation becomes up to +581 mC of upward bias on temp1_input.
> At 3.3 V vref, 1 ADC LSB is 0.806 mV, so adjacent 12-bit codes collapse to
> the same millivolt value (for example, raw codes 875 and 876 both truncate
> to 705 mV and report 27581 mC instead of 27507 mC and 27038 mC).
> 
> Keeping vref in microvolts from devm_regulator_get_enable_read_voltage()
> in rp1_adc_probe() and scaling in microvolts with 64-bit rounded division
> would preserve the full 12-bit resolution for temperature and remove the
> downward bias on voltage inputs.

Right, for example raw values 875 and 876 both give 705 mV. v3 will
keep vref in microvolts and round instead of truncating.
 
> [ ... ]
> 
> > +	rp1_adc_hw_init(rp1);
> > +
> > +	hwmon = devm_hwmon_device_register_with_info(dev, "rp1_adc", rp1,
> > +						     &rp1_adc_chip_info, NULL);
> > +	return PTR_ERR_OR_ZERO(hwmon);
> > +}
> > +
> > +static int rp1_adc_suspend(struct device *dev)
> > +{
> > +	struct rp1_adc_data *rp1 = dev_get_drvdata(dev);
> > +
> > +	clk_disable_unprepare(rp1->clk);
> > +
> > +	return 0;
> > +}
> 
> [Severity: Low]
> Should RP1_ADC_CS_EN and RP1_ADC_CS_TS_EN be cleared on teardown and
> suspend?
> 
> rp1_adc_probe() enables the ADC block via rp1_adc_hw_init() without
> registering a devm cleanup action, and rp1_adc_read_temp() sets
> RP1_ADC_CS_TS_EN without ever clearing it.  In rp1_adc_suspend(), gating
> rp1->clk without first clearing RP1_ADC_CS leaves the analog ADC and
> temperature sensor bias circuitry powered when RP1 is not powered off, and
> the same happens on driver unbind or if hwmon registration fails.
> 
> Registering a devm_add_action_or_reset() callback right after
> rp1_adc_hw_init() to write 0 to RP1_ADC_CS, and clearing RP1_ADC_CS in
> rp1_adc_suspend() before disabling the clock, would power down the analog
> block cleanly.

Yes, v3 will clear CS in suspend before gating the clock, and on unbind
through a devm action.

> 
> [ ... ]
> 
> > +static DEFINE_SIMPLE_DEV_PM_OPS(rp1_adc_pm_ops, rp1_adc_suspend, rp1_adc_resume);
> 
> [ ... ]
> 
> > +static struct platform_driver rp1_adc_driver = {
> > +	.probe = rp1_adc_probe,
> > +	.driver = {
> > +		.name = "rp1-adc",
> > +		.of_match_table = rp1_adc_match_table,
> > +		.pm = pm_ptr(&rp1_adc_pm_ops),
> > +	},
> > +};
> 
> [Severity: Low]
> Should this use pm_sleep_ptr(&rp1_adc_pm_ops) instead of pm_ptr()?
> 
> DEFINE_SIMPLE_DEV_PM_OPS() only populates system sleep callbacks gated on
> CONFIG_PM_SLEEP, so with CONFIG_PM=y and CONFIG_PM_SLEEP=n, pm_ptr() keeps
> an all-NULL rp1_adc_pm_ops struct referenced and prevents dead-code
> elimination.

Good catch, will switch to pm_sleep_ptr().

-- 
Cheers,
Cheng-Yang
