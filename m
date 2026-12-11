Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988413;
	b=RTpbHAtWoJXmsww8Kp9kS41thXW0IwCECOjG/W/TPZbbvVTFkhcfcGVJJC/5YZ760+vq
	 IWRRXZNa+nWGiB+nQCibSX2j30gpt7X9er+Rqd/cMv6MFhYg7+/NH1D9JoPlw9zEUJ45V
	 hRw3N+DJ32BqqwlVJmjf++z4oIlwuSgxFesbl7QY3hcS1zG9T4junfzroNyPuXYmqkRQw
	 qAq1D/IPzajrBFTMkTbnIEViIysjxzkM6kWaDl6EILVB+cCzOqmzu8soyPsebSN6fzvYC
	 lFI6//M5vxfWN7LqENnCVCWgSHunC0TRBzMu2fbA/VSiIl19ESwXnqWzghwdw32FH9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=51O8KRqJMKqyy/eu7X4N/QlymnqjCMoaJ4uQSdpNaiI=;
	b=hGuwCnDdooHbamfcSlyp1TsW7JWQDq/jpWDz5dF7h4CBnDrHXPWOsF6jI60KJl3HSKFY
	 gB2uXUJpyBOiZ97GDthIu7zfqcmF8NFjNHX4s2+fReT3Oy696+EwWowLmllNbPfYaYBIt
	 RtDfEVyyKzhgqPX4g94qt0vxOn29IRH8fZ21fyM6vNQjlRt5FViXhyUXoGv7SH26QaILe
	 1MGArgp2SBnbqgrlAdbTY8F+YgFpstyqib+5hdyZCnLe7jjLtlhoJJ71zupuLAYG2+0Ys
	 2IAjqK++gEUqNd4l76UlexCt+e0sTuztU1fNsyvqzjXnJ/th1ZnnmVemPoSAIPQBUng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JMizs2rD;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1FD606A325
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 11:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B1FD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JMizs2rD
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so415850f8f.3
        for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 03:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796988411; x=1797593211; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=51O8KRqJMKqyy/eu7X4N/QlymnqjCMoaJ4uQSdpNaiI=;
        b=JMizs2rDTgJvBeW722zxmBqbyWAiJix4usz7nqWJ4/oZOLQT4CQcEY5KA/zbjVF03R
         PP3Zubi027rD8cXrIbF0VPLhBVYBaMISMaquaWaFTuf90rz+Vg+/cNiqH5ytUbexXvH1
         XPvvVK6odLMBE8OValCL9of3vEd7vNoMDk9xg2mXMYvu7kU02NbDhpOH4SNKCMdyRZ5T
         aOBzsjsADxxnrU7260UwpqL61l1P6H/qgVmdVmQf6E9rsYTgp0i2eePdJTBeGEUZahxd
         rNqyU+Pr7s3P7qxSPogApOKT0Dt0X04CVNOx51qbxmaywH0nqsMsRaOI61SdpZXIeAQP
         fSTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988411; x=1797593211;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=51O8KRqJMKqyy/eu7X4N/QlymnqjCMoaJ4uQSdpNaiI=;
        b=HVmihwa/9C8TL1udgzxZzp/t7TD2vnz89MNmYdU3tmVEux5xEegjQaI0vL7mrpUOw6
         EITROOM9mVVcbeHZloUvMsUnibrCWDOpHYDGNyHnLkF5V0JJ8ZvEqpZfGfLvQrBaqRq9
         JDhqxz2Xg3JE6/Rk7TdMQVWsElR+co+6L6l4MtxsyadqWGQ2uk4Y3iuGgQ2W7tWbHlFb
         qrlJvAAGhrUF8wzsMER49vROUmfa6/MFFHNEoFxSJXqj8sIIzXA5FeNDlepOdrPkpQX1
         ffBgduyFVRykOEX1IeUNc+nXfIr2+C7Ytmqe4uYmE7QDjiP6MafhP3XA7ahmJ6qVr8tn
         eCmw==
X-Forwarded-Encrypted: i=1; AL+hErHvIbnhqtvtez2SsD7mHQRstaIBwai9m+1X6Das1h6FRGg/oJYMsQEJft+mNSkesH3JgOKw+1WBdyv9kA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXilcObuB0rRJbALg5pp2aWFmqz85abM9cVFDY39fel0QfTOTo
	uXGbz7+Uujp5qfEVSetyhaD3ppBsAgCDz5D2TQoouhVqttXMqUT1VbGNSpNHVASvEGI=
X-Gm-Gg: AZFdTZesf2GjkucodSrpJ13qyNJyPM3EvxMBqnZJ+9wZRQ2R3MCFa8/Q/bCfpUuI/hc
	jVmOy7Iwnvw5eFerF1DL7RX51wSFoyuz0fK2iSCmywPtEGGEHP0gd5392wZKUV6ehBMi4yq5594
	iNE4parmQWYpomZGB4+fDBL4VdX2B/sZcsO2HYtRiU7rFnugQjUG0qA2eHzuEkrB8OA+c0x6icS
	Kc7dUjEEnwKV6iKEc3KkYviD471UbVm6Axxiu7d1qNf7I9drZAmW3EQTUiP8on1WbN3xdv63KTa
	MfzzYe3fRPB05z7KvVMwdIkO3OBEDf6sifoJmFkRv6+tbNpQWq+b6ClJ+bLevkd3kl4l9BnHW4C
	Rl40979GCXW0GJSaODhjRiz8E7tShzouLPr3kvuK7EA6H+EtohjPjpe9H8IxZVsq6BL9o77RZrX
	EUsXkaY8yNETl3UdyeCIXVeSvaPcgO+lR2s+aoSXo7e7dAB1RMvnk/sVHMsgM1LDsRXwbCBh7Td
	+c33t0x1/MqlNEk88kjzzWjp3q+37iWlBzUDLFefW6/zkJTpSAIshHIRmHqE8knlLMYhscaWxTo
	EIZtymYbVTKLyeXrR/rpqF0VRVo1yuvc7KM+2h1PKO0Ky3J8tbpkKnRwe4b19zJAzY/qcBuu
X-Received: by 2002:a05:6000:40dd:b0:4a9:760f:1824 with SMTP id ffacd0b85a97d-4e33f8dba71mr3906456f8f.21.1796988410829;
        Fri, 11 Dec 2026 03:26:50 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290babcsm4619390f8f.45.2026.12.11.03.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:26:50 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Fri, 11 Dec 2026 12:30:53 +0100
To: Gary Guo <gary@garyguo.net>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	linux-pwm@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, devicetree@vger.kernel.org,
	florian.fainelli@broadcom.com, rjui@broadcom.com,
	sbranden@broadcom.com, bcm-kernel-feedback-list@broadcom.com,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	naush@raspberrypi.com, svarbanov@suse.de, linux@roeck-us.net,
	linux-hwmon@vger.kernel.org, krzysztof.kozlowski@oss.qualcomm.com
Subject: Re: [PATCH v14 2/3] pwm: rp1: Add RP1 PWM controller driver
Message-ID: <axve7XJ9Ise9a7hA@apocalypse>
References: <20261125162453.23573-1-andrea.porta@suse.com>
 <20261125162453.23573-3-andrea.porta@suse.com>
 <DN9POZ0N51IL.1ZSILRZ11NKMV@garyguo.net>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DN9POZ0N51IL.1ZSILRZ11NKMV@garyguo.net>

Hi Gary,

On 21:25 Tue 01 Dec     , Gary Guo wrote:
> On Wed Nov 25, 2026 at 4:24 PM GMT, Andrea della Porta wrote:
> > From: Naushir Patuck <naush@raspberrypi.com>
> >
> > The Raspberry Pi RP1 southbridge features an embedded PWM
> > controller with 4 output channels, alongside an RPM interface
> > to read the fan speed on the Raspberry Pi 5.
> >
> > Add the supporting driver.
> >
> > Signed-off-by: Naushir Patuck <naush@raspberrypi.com>
> > Co-developed-by: Stanimir Varbanov <svarbanov@suse.de>
> > Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
> > Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> >  MAINTAINERS           |   7 +
> >  drivers/pwm/Kconfig   |   7 +
> >  drivers/pwm/Makefile  |   1 +
> >  drivers/pwm/pwm-rp1.c | 428 ++++++++++++++++++++++++++++++++++++++++++
> >  4 files changed, 443 insertions(+)
> >  create mode 100644 drivers/pwm/pwm-rp1.c
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 93abbb315065..5c7b280a2bdb 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -23376,6 +23376,13 @@ F:	drivers/clk/clk-rp1.c
> >  F:	drivers/misc/rp1/
> >  F:	drivers/pinctrl/pinctrl-rp1.c
> >  
> > +RASPBERRY PI RP1 PWM DRIVER
> > +M:	Andrea della Porta <andrea.porta@suse.com>
> > +L:	linux-pwm@vger.kernel.org
> > +S:	Maintained
> > +F:	Documentation/devicetree/bindings/pwm/raspberrypi,rp1-pwm.yaml
> > +F:	drivers/pwm/pwm-rp1.c
> > +
> >  RC-CORE / LIRC FRAMEWORK
> >  M:	Sean Young <sean@mess.org>
> >  L:	linux-media@vger.kernel.org
> > diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
> > index 729776086879..523789e82355 100644
> > --- a/drivers/pwm/Kconfig
> > +++ b/drivers/pwm/Kconfig
> > @@ -637,6 +637,13 @@ config PWM_ROCKCHIP
> >  	  Generic PWM framework driver for the PWM controller found on
> >  	  Rockchip SoCs.
> >  
> > +config PWM_RASPBERRYPI_RP1
> > +	tristate "RP1 PWM support"
> > +	depends on MISC_RP1 || COMPILE_TEST
> > +	depends on HAS_IOMEM
> > +	help
> > +	  PWM framework driver for Raspberry Pi RP1 controller.
> > +
> >  config PWM_SAMSUNG
> >  	tristate "Samsung PWM support"
> >  	depends on PLAT_SAMSUNG || ARCH_S5PV210 || ARCH_EXYNOS || COMPILE_TEST
> > diff --git a/drivers/pwm/Makefile b/drivers/pwm/Makefile
> > index 5630a521a7cf..c07fd24f69f3 100644
> > --- a/drivers/pwm/Makefile
> > +++ b/drivers/pwm/Makefile
> > @@ -57,6 +57,7 @@ obj-$(CONFIG_PWM_RENESAS_RZG2L_GPT)	+= pwm-rzg2l-gpt.o
> >  obj-$(CONFIG_PWM_RENESAS_RZ_MTU3)	+= pwm-rz-mtu3.o
> >  obj-$(CONFIG_PWM_RENESAS_TPU)	+= pwm-renesas-tpu.o
> >  obj-$(CONFIG_PWM_ROCKCHIP)	+= pwm-rockchip.o
> > +obj-$(CONFIG_PWM_RASPBERRYPI_RP1)	+= pwm-rp1.o
> >  obj-$(CONFIG_PWM_SAMSUNG)	+= pwm-samsung.o
> >  obj-$(CONFIG_PWM_SIFIVE)	+= pwm-sifive.o
> >  obj-$(CONFIG_PWM_SL28CPLD)	+= pwm-sl28cpld.o
> > diff --git a/drivers/pwm/pwm-rp1.c b/drivers/pwm/pwm-rp1.c
> > new file mode 100644
> > index 000000000000..30ab06b4cb75
> > --- /dev/null
> > +++ b/drivers/pwm/pwm-rp1.c
> > @@ -0,0 +1,428 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/*
> > + * pwm-rp1.c
> > + *
> > + * Raspberry Pi RP1 PWM.
> > + *
> > + * Copyright © 2026 Raspberry Pi Ltd.
> > + *
> > + * Author: Naushir Patuck (naush@raspberrypi.com)
> > + *
> > + * Based on the pwm-bcm2835 driver by:
> > + * Bart Tanghe <bart.tanghe@thomasmore.be>
> > + *
> > + * Datasheet: https://pip-assets.raspberrypi.com/categories/892-raspberry-pi-5/documents/RP-008370-DS-1-rp1-peripherals.pdf?disposition=inline
> > + *
> > + * Limitations:
> > + * - Channels can be enabled/disabled through a global update flag, while the
> > + *   period and duty per-channel registers are independently updatable, and
> > + *   they are latched on the end of (specific channel) period strobe.
> > + *   This means that period and duty changes might result in glitches if the
> > + *   period/duty is changed exactly during an end of period strobe.
> > + * - Since the duty/period registers are freely updatable (do not depend on
> > + *   the global update flag), setting one of them close to the period end and
> > + *   the other right afterwards results in a mixed output for that cycle because
> > + *   the write ops are not atomic.
> > + * - The global update flag prevents mis-sampling of multi-bit bus signals in
> > + *   the PWM clock domain. This ensures that all PWM channel settings update
> > + *   on the same PWM clock cycle. Channels start in sync only if they share the
> > + *   same period.
> > + * - If both duty and period are set to 0, the output is a constant low signal
> > + *   if polarity is normal or a constant high signal if polarity is inversed.
> > + * - When disabled the output is driven to 0 if polarity is normal, or to 1
> > + *   if polarity is inversed.
> > + * - Disabling the PWM stops the output immediately, without waiting for current
> > + *   period to complete first.
> > + * - Channels are phase-capable, but on RPi5, the firmware can use a channel
> > + *   phase register to report the RPM of the fan connected to that PWM
> > + *   channel. As a result, phase control will be ignored for now.
> > + */
> > +
> > +#include <linux/bitfield.h>
> > +#include <linux/bits.h>
> > +#include <linux/clk.h>
> > +#include <linux/err.h>
> > +#include <linux/io.h>
> > +#include <linux/module.h>
> > +#include <linux/of.h>
> > +#include <linux/platform_device.h>
> > +#include <linux/pwm.h>
> > +#include <linux/units.h>
> > +#include <linux/spinlock.h>
> > +
> > +#define RP1_PWM_GLB_CTRL			0x000
> > +#define RP1_PWM_GLB_CTRL_CHANNEL_ENABLE(chan)	BIT(chan)
> > +#define RP1_PWM_GLB_CTRL_SET_UPDATE		BIT(31)
> > +
> > +#define RP1_PWM_CHAN_CTRL(chan)			(0x014 + ((chan) * 0x10))
> > +#define RP1_PWM_CHAN_CTRL_POLARITY		BIT(3)
> > +#define RP1_PWM_CHAN_CTRL_FIFO_POP_MASK		BIT(8)
> > +#define RP1_PWM_CHAN_CTRL_MODE			GENMASK(2, 0)
> > +enum rp1_pwm_ctrl_mode {
> > +	RP1_PWM_CHAN_CTRL_MODE_ZERO,
> > +	RP1_PWM_CHAN_CTRL_MODE_TE_MS,
> > +	RP1_PWM_CHAN_CTRL_MODE_PC_MS,
> > +	RP1_PWM_CHAN_CTRL_MODE_PD_ENC,
> > +	RP1_PWM_CHAN_CTRL_MODE_MSB_SER,
> > +	RP1_PWM_CHAN_CTRL_MODE_PPM,
> > +	RP1_PWM_CHAN_CTRL_MODE_LE_MS,
> > +	RP1_PWM_CHAN_CTRL_MODE_LSB_SER,
> > +};
> > +
> > +#define RP1_PWM_CHAN_CTRL_DEFAULT		(RP1_PWM_CHAN_CTRL_FIFO_POP_MASK +  \
> > +						FIELD_PREP(RP1_PWM_CHAN_CTRL_MODE, \
> > +						RP1_PWM_CHAN_CTRL_MODE_TE_MS))
> > +
> > +#define RP1_PWM_RANGE(chan)			(0x018 + ((chan) * 0x10))
> > +#define RP1_PWM_PHASE(chan)			(0x01C + ((chan) * 0x10))
> > +#define RP1_PWM_DUTY(chan)			(0x020 + ((chan) * 0x10))
> > +
> > +#define RP1_PWM_NUM_PWMS			4
> > +
> > +struct rp1_pwm {
> > +	void __iomem *base;
> > +	struct clk *clk;
> > +	unsigned long clk_rate;
> > +	bool clk_enabled;
> > +	spinlock_t lock; /* sync for RP1_PWM_GLB_CTRL RMW access */
> > +};
> > +
> > +struct rp1_pwm_waveform {
> > +	u32 period_ticks;
> > +	u32 duty_ticks;
> > +	bool enabled;
> > +	bool inverted_polarity;
> > +};
> > +
> > +static void rp1_pwm_apply_config(struct pwm_chip *chip)
> > +{
> > +	struct rp1_pwm *rp1 = pwmchip_get_drvdata(chip);
> > +	u32 value;
> > +
> > +	/* update the changed registers on the next strobe to avoid glitches */
> > +	value = readl(rp1->base + RP1_PWM_GLB_CTRL);
> > +	value |= RP1_PWM_GLB_CTRL_SET_UPDATE;
> > +	writel(value, rp1->base + RP1_PWM_GLB_CTRL);
> > +}
> > +
> > +static int rp1_pwm_request(struct pwm_chip *chip, struct pwm_device *pwm)
> > +{
> > +	struct rp1_pwm *rp1 = pwmchip_get_drvdata(chip);
> > +	u32 value, polarity;
> > +
> > +	/* init channel to reset defaults, preserving the polarity bit */
> > +	value = readl(rp1->base + RP1_PWM_CHAN_CTRL(pwm->hwpwm));
> > +	polarity = FIELD_GET(RP1_PWM_CHAN_CTRL_POLARITY, value);
> > +	value = u32_replace_bits(RP1_PWM_CHAN_CTRL_DEFAULT, polarity, RP1_PWM_CHAN_CTRL_POLARITY);
> > +	writel(value, rp1->base + RP1_PWM_CHAN_CTRL(pwm->hwpwm));
> > +
> > +	return 0;
> > +}
> > +
> > +static int rp1_pwm_round_waveform_tohw(struct pwm_chip *chip,
> > +				       struct pwm_device *pwm,
> > +				       const struct pwm_waveform *wf,
> > +				       void *_wfhw)
> > +{
> > +	struct rp1_pwm *rp1 = pwmchip_get_drvdata(chip);
> > +	u64 period_ticks, duty_ticks, offset_ticks;
> > +	struct rp1_pwm_waveform *wfhw = _wfhw;
> > +	u64 clk_rate = rp1->clk_rate;
> > +	int ret = 0;
> > +
> > +	if (!wf->period_length_ns) {
> > +		*wfhw = (typeof(*wfhw)){
> > +			.enabled = false,
> > +			.inverted_polarity = false,
> 
> Hi Andrea,
> 
> I found an issue here: when testing adding a fan (with a local DT patch) to
> enable cooling device, I found that when I set cooling state to 0, the PWM is
> disabled and the fan becomes running at full speed instead.
> 
> I believe this is the intended behaviour of the PWM waveform API, so the code

Hi Gary,
thanks for testing this!

yes, the behaviour when disabling a channel is pretty much arbitrary as long
as it saves on power, as explained by Uwe here:

https://lore.kernel.org/all/aiHn5-gQMbjttrR6@monoceros/#t

> above isn't wrong. However the comment at the top says:
> 
> > When disabled the output is driven to 0 if polarity is normal, or to 1                                                                                                    
> > if polarity is inversed.
> 
> Which isn't true.

Ack.

> 
> I think this should either:
> 
> * Skip updating the PWM polarity if the switching from enabled to disabled
>   state.

This is perfectly legit to do from the PWM core perspective, but
as stated in the above link and also here (see comment from Uwe):

https://lore.kernel.org/all/alowzfIvKGFkZI1q@monoceros/

the consumer should not rely on disabled channel to be low and
should not disable the channel instead. Which makes me think that
the preferred solution is your second proposal, here below:

> 
> Or
> 
> * Remove the comment about disabling behaviour, and somehow make
>   pwm_enable_reg_enable available via device tree?

Seems to be the correct route, even though it would mean tinkering with
pwm-fan driver plus bindings, which I'd like to avoid if not necessary.

An opinion from Uwe about what solution is best would be great here...

Many thanks,
Andrea

> 
> Best,
> Gary
> 
> > +		};
> > +		return 0;
> > +	}
> > +
> > +	period_ticks = mul_u64_u64_div_u64(wf->period_length_ns, clk_rate, NSEC_PER_SEC);
> > +
> > +	/*
> > +	 * The period is limited to U32_MAX, and it will be decremented by one later
> > +	 * to allow 100% duty cycle.
> > +	 */
> > +	if (period_ticks > U32_MAX) {
> > +		period_ticks = U32_MAX;
> > +	} else if (period_ticks < 2) {
> > +		period_ticks = 2;
> > +		ret = 1;
> > +	}
> > +
> > +	duty_ticks = mul_u64_u64_div_u64(wf->duty_length_ns, clk_rate, NSEC_PER_SEC);
> > +	duty_ticks = min(duty_ticks, period_ticks);
> > +	offset_ticks = mul_u64_u64_div_u64(wf->duty_offset_ns, clk_rate, NSEC_PER_SEC);
> > +	if (offset_ticks >= period_ticks)
> > +		offset_ticks = period_ticks - 1;
> > +	if (duty_ticks && offset_ticks &&
> > +	    duty_ticks + offset_ticks >= period_ticks) {
> > +		wfhw->duty_ticks = period_ticks - duty_ticks;
> > +		wfhw->inverted_polarity = true;
> > +	} else {
> > +		wfhw->duty_ticks = duty_ticks;
> > +		wfhw->inverted_polarity = false;
> > +	}
> > +	/* Account for the extra tick at the end of the period */
> > +	wfhw->period_ticks = period_ticks - 1;
> > +
> > +	wfhw->enabled = true;
> > +
> > +	return ret;
> > +}
> > +
> 
