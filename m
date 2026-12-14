Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236913;
	b=M3qJp/8sWPACXDNJgyRelm8hoHKuAJZ0WsvG2tChx/2RrPLuDq347PFVtmKJGoe+xQR9
	 U7S5IdHEIcSTmlfwEqb7d252rn2WSYu/e1Jky+sV67Nqpg+Bli3WKMX7dw9yHjV0eWReD
	 Gjyb4TBexRYd25ExzX2CrRSmXi5Syb21J7W7fWcnM3g8YRQ+zFdWE1tySRJUlDP6QsI+Q
	 NnmJlDY5haLXrBs5vswb2ooTsEExXe4oKqw8qw01DUd7mJT6kZaxZJu0k3ttfHFPLn2FM
	 9Yvlx2+FgbDxJ7FbpekBXkTj2mV9FjPN45EFweSHg+GkCwQ2ya4vwKFXeT2XZjzLoTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236913;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l9x07graDWFbOYWFyR0g1HAt8ARJrB8EGjanviLnBzk=;
	b=WXbIesp+vREuVNcBydsmmXG5EH803Wrx0lE/m92rXvBkNJ9FRDAmsR/8SdrXbUugkcwj
	 bIsGj0rBqj0JPJ6JtMp6o/COoHzM99Hncsk+HPJy2gxEdB5SCzcudY295QOV1abr6b0+J
	 h3e/ywHVwo6KLhgDvnXOzOMxmZx7R05/sDvjxtlLNEMxJr1Ucf5MNIoQWC8wqmAaW77EJ
	 5dCbcmjev22dhptC7YGYIkyzyVYW9rtTVq9UqZdfPMcB0f5vCEwPKH8IGiMJ2v7/7fpmt
	 +GljAcvsbVtvvB0oMweJeCfrVZlUy2/mJse2hAgTY1QEWdYJ8zJmrgk/ITugHGk16/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NdB1s9Xu;
	arc=none smtp.remote-ip=95.215.58.124
Received: from mta1.migadu.com (out-124.mta1.migadu.com [95.215.58.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4A3606A327
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 08:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4A3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NdB1s9Xu
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4VeJ6G2G3QZ2JxIRQvtCmL0q52exanxwzxwIlaAnqdA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797236911; v=1; x=1797841711;
 b=NdB1s9XumS89OPBWarhKD670YvqSTpPFmHjn+vJqOb53Xb/UOdlvOapsTpoWpYTYWhpHL0Gl
 YssFrUXRzVboz/auDBiGoXbdlrST2A0ZpQ9xOX1QmwMdt20wrVu19xNGQSPtdi2A+bb+cTq/8sR
 ER4lbsqb5/Isfj2N8dZKVcxE=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9454f55fcb4e0b5f;
	Mon, 14 Dec 2026 08:28:30 +0000
X-Mizu-Trace-ID: 9454f55fcb4e0b5f
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 16:28:12 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <20261214155220.1137@ccyhp.duckdns.org>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-1-cheng-yang.chou@linux.dev>
 <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>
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
In-Reply-To: <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>

Hi Stefan,

On Sun, Dec 13, 2026 at 09:16:59PM +0100, Stefan Wahren wrote:
[...]
> > +++ b/Documentation/hwmon/rp1-adc.rst
> > @@ -0,0 +1,35 @@
> > +.. SPDX-License-Identifier: GPL-2.0
> > +
> > +Kernel driver rp1-adc
> > +=====================
> > +
> > +Supported chips:
> > +
> > +  * Raspberry Pi RP1 (on the Raspberry Pi 5)
> > +
> > +    Prefix: 'rp1_adc'
> > +
> > +    Datasheet: https://datasheets.raspberrypi.com/rp1/rp1-peripherals.pdf
> > +
> > +Authors:
> > +
> > +  - Phil Elwell <phil@raspberrypi.com>
> > +  - Stanimir Varbanov <svarbanov@suse.de>
> > +
> > +Description
> > +-----------
> > +
> > +The RP1 I/O controller contains a successive-approximation ADC with 12-bit
> > +resolution (ENOB 9.5 bits) at 500 kSPS. It has four external inputs and an
> > +internal temperature sensor. Each reading starts a single conversion, scaled
> > +by the voltage of the vref supply.
> > +
> > +Sysfs entries
> > +-------------
> > +
> > +======================= ======================================================
> > +in[0-3]_input		Voltage of ADC input ain0 to ain3 in millivolts
> > +in[0-3]_label		"ain0" to "ain3"
> It would be nice to document somewhere if and to which signal ain0 ... 3 is
> connected on a Raspberry Pi 5.

Well, i couldn't find this in any public document. On my rpi5, ain0 and
ain1 read steady values (about 1.47V and 2.59V), and ain2 and ain3 drift
as if they were not connected.

Phil, or other rpi folks, do you know what ain0 and ain1 are connected
to? If that can be shared, i will add it to doc, thanks.

[...]
> > @@ -0,0 +1,243 @@
> > +// SPDX-License-Identifier: GPL-2.0+
> > +/*
> > + * Driver for the RP1 ADC and temperature sensor
> > + *
> > + * Copyright (C) 2023 Raspberry Pi Ltd.
> > + * Copyright (c) 2025, SUSE.
> nit: please decide for one variant of (C)

Ack, will use (C) for both in v3.

> > + */
> > +
> > +#include <linux/clk.h>
> > +#include <linux/err.h>
> > +#include <linux/hwmon.h>
> > +#include <linux/io.h>
> > +#include <linux/iopoll.h>
> > +#include <linux/math64.h>
> > +#include <linux/mod_devicetable.h>
> > +#include <linux/module.h>
> > +#include <linux/platform_device.h>
> > +#include <linux/pm.h>
> > +#include <linux/regulator/consumer.h>
> > +
> > +#define RP1_ADC_CS			0x00
> > +#define RP1_ADC_RESULT			0x04
> > +#define RP1_ADC_INTE			0x18
> > +
> > +#define RP1_ADC_RWTYPE_SET		0x2000
> > +#define RP1_ADC_RWTYPE_CLR		0x3000
> > +
> > +#define RP1_ADC_CS_AINSEL_MASK		0x7
> > +#define RP1_ADC_CS_AINSEL_SHIFT		12
> > +#define RP1_ADC_CS_ERR_STICKY		0x400
> > +#define RP1_ADC_CS_ERR			0x200
> > +#define RP1_ADC_CS_READY		0x100
> > +#define RP1_ADC_CS_START_ONCE		0x4
> > +#define RP1_ADC_CS_TS_EN		0x2
> > +#define RP1_ADC_CS_EN			0x1
> nit: these 6 defines looks like bits and the BIT( .. ) would make it easier
> to read

Ack.

> > +
> > +#define RP1_ADC_TEMP_CHAN		4
> > +#define RP1_ADC_RAW_MAX			0xfff
> > +
> > +struct rp1_adc_data {
> > +	void __iomem		*base;
> > +	struct clk		*clk;
> > +	int			vref_mv;
> > +};
> > +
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
> > +
> > +	/* Asserted if the completed conversion had a convergence error */
> > +	if (readl(rp1->base + RP1_ADC_CS) & RP1_ADC_CS_ERR)
> > +		return -EIO;
> > +
> > +	regval = readl(rp1->base + RP1_ADC_RESULT);
> > +	*mv = rp1->vref_mv * regval / RP1_ADC_RAW_MAX;
> Is it safe to use the whole 32 bit regval? No masking with RP1_ADC_RAW_MAX
> necessary?

The result is in bits 11:0. The upper bits read as 0 on my board, but
nothing documents them, so i'll just mask the value.

> > +
> > +	return 0;
> > +}
> > +
> > +static int rp1_adc_read_temp(struct rp1_adc_data *rp1, long *val)
> > +{
> > +	int ret, mv;
> > +
> > +	writel(RP1_ADC_CS_TS_EN, rp1->base + RP1_ADC_RWTYPE_SET + RP1_ADC_CS);
> This looks like enabling the temperature sensor for every read operation.
> 
> So we cannot move this into rp1_adc_hw_init(), rp1_adc_resume(), ...?
> 

Ah, thanks for pointing it out. We can. Nothing clears TS_EN after a
temperature read, so the sensor stays on from then on anyway. I'll fix
this in v3.

[...]
> > +static int rp1_adc_probe(struct platform_device *pdev)
> > +{
> > +	struct device *dev = &pdev->dev;
> > +	struct rp1_adc_data *rp1;
> > +	struct device *hwmon;
> > +	int ret;
> > +
> > +	rp1 = devm_kzalloc(dev, sizeof(*rp1), GFP_KERNEL);
> > +	if (!rp1)
> > +		return -ENOMEM;
> > +
> > +	rp1->base = devm_platform_ioremap_resource(pdev, 0);
> > +	if (IS_ERR(rp1->base))
> > +		return PTR_ERR(rp1->base);
> > +
> > +	rp1->clk = devm_clk_get_enabled(dev, NULL);
> > +	if (IS_ERR(rp1->clk))
> > +		return dev_err_probe(dev, PTR_ERR(rp1->clk), "can't get clock\n");
> > +
> > +	ret = clk_set_rate(rp1->clk, 50000000);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "can't set clock rate\n");
> > +
> > +	ret = devm_regulator_get_enable_read_voltage(dev, "vref");
> > +	if (ret < 0)
> > +		return dev_err_probe(dev, ret, "can't get vref voltage\n");
> > +
> > +	rp1->vref_mv = DIV_ROUND_CLOSEST(ret, 1000);
> > +
> > +	platform_set_drvdata(pdev, rp1);
> > +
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
> Shouldn't we disable the regulator here?

vref is a fixed regulator that is always on, so disabling it wouldn't
change anything. But as Sashiko pointed out [1], the ADC and the
temperature sensor stay powered in suspend. In v3, suspend will clear
CS.EN and CS.TS_EN before it gates the clock, and unbind will do the
same.

[1] https://lore.kernel.org/all/sashiko-outbox-267092@kernel.org/

Thanks.

-- 
Cheers,
Cheng-Yang
