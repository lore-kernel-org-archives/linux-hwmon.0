Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193043;
	b=TzKw3H+GZx0KtqXlUWbo7N061eFEl8IiQmekzJWafew89Pwi8zu8EVYfGfMcfm5kmD42
	 Orkg/FtSVuy6H9HhcYqoYMbMa99zT149V/UXqVGRQIJBXWKBg+8qamy73E0KS33Chy1ak
	 6NddFB0V5vRZRgmHkEPk+1Qua8Dpjv7xTN681IH2avLwmrFicgGoSRwv15mi36Tvp4Z/H
	 nJ322Haxczm9jgG0muwjMhD/dM9HMhbjq+gfe6MT2h+wE1BkpDQ25DXaKLx/pVNz8WEum
	 Uzipe4fMr1U6cnOQbqGcg04PWIoSxSnjVxr463ICh4T2ucHGn0xHNoh596m/QYJtvWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193043;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=TUbT709JEU/Kr5nGEVodaFR8Lc+5AVrKRLV/q37/n20=;
	b=h6szWtp+0Wwezv3EfwMigL2VSvtiBh89b1cVKFJo5CBFQ1lxFHFngqrRQU+tPFoxinHs
	 IxojvCCVxR/8WouBbEDwDRR/M59Ytsel0VBSIBOhjQC/JRn2u84m5JghGkeuqEWqmwcK1
	 tmRplMC7BHGnsgZcHJC9ROZHexK8JuOt36VsNMneswrfEC7TFS6Ao6ttcdR5tDYDQsfnZ
	 EvuiK8ziudHopFS9F6FkZPmjeRsH0pusFOQhIycwq2g5QaggmNEOt9epWvHezUwurrMT/
	 KvhUAdy8tYhfoBiYL/jpFmmwwAm8r5gRnPxk+UWnmaUz9/TT/9iqdO1fLKQpkWC/ibw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b="L6GS/FFy";
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04ED606A327
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 20:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=L6GS/FFy
DKIM2-Signature:  i=1; m=1; t=1797193040;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:KLS4N+LKptk3TXqfIOKaa4Au5a9D
   J9vps4ruS+ARpUR/SUy2AjHIMnaP5HkA+s47Ck4i96M3yPsMnOjWOPTEOyhz490O8q+L9SAHt6o
   8bKKPe7bbtVqntRx5eMV/XNbOCepaZQsgnKTuSijCyu7Rnr6lohJGj3DIS3Noj8ZnE/U6aotJME
   x7b/dH+CY/PEX2LStDp5rzmrz3j9mFqDwpPkwI+TNQQn2i2x6bFKRyYX4az7qMfBaPvYY2MqAO7
   n2KZed2j/DASrbKqRfmZVwijBEHCvjFlYS66FJX2XkJRyfCF9Ez3b2my9bjcno17wtDvP4bbq1C
   7YmkyjLC7MfSPg==;
Message-Instance:  m=1;
 h=sha256:
   xUd4TXe67xwGZezuG16XI6fvTl/TzCuNKBtujqWEnUQ=:
   j2lyzKXVlSNAMCHDdmzlOb3mTXC+AX41CTmFkjE596k=,
  sha512:
   SlPb834hkClDYQacihZpZ3u3CI+JrjJPYsS/59TWkTscX7TcKYy0D1M0elR672EwyNph4q/wDNW++TzQIT+hmQ==:
   DS1uSjWWLSg6gm2D087ilkM/EgWeM70o9uTHNNrl0x2lk+NfKHFiu+uiT1Ldf979gsHlfkIBVdNuFCboYIce1A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1797193024; x=1797797824; i=wahrenst@gmx.net;
	bh=TUbT709JEU/Kr5nGEVodaFR8Lc+5AVrKRLV/q37/n20=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=L6GS/FFy5dMlkiM4E3JMjvAEal0F5cWLMAE/idW6Jb0rXuYWNcXdQD/1x2eDxhQq
	 9EWmoikfybdBRLq3YmEhuWL4oslPIzzPhA4Hw3vw0nTDAR0kwvQTtMOnS5HukantL
	 BLTGNBx3Z+bmz5gw98DfxeO34J+AuD1rb3YjdHEMRlfks6biGBP+u9npo2BZ9Rs3j
	 Px93gU8YViuk2a7gJmBpa5ubmdZ+tK9xuASG5UxcMLxSUcnO6L/L0f7fCfhZcuRa9
	 dtYGiXExJZpmL0SKV3FoeQIBzMlyv3GcUm30CLlSKsqJyTxfeomLIywzssmJBOL7Z
	 oGYbsGbSkRiMwKjYvQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MBm1U-1xiI3w1QBY-00EXg6; Sun, 13
 Dec 2026 21:17:04 +0100
Message-ID: <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>
Date: Sun, 13 Dec 2026 21:16:59 +0100
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Stanimir Varbanov <svarbanov@suse.de>,
 Andrea della Porta <andrea.porta@suse.com>
Cc: Phil Elwell <phil@raspberrypi.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
 Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com,
 Jonathan Bell <jonathan@raspberrypi.com>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-1-cheng-yang.chou@linux.dev>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261213171954.86438-1-cheng-yang.chou@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:B9ZP/JMkxnc1ejIfAug7KCiDSbpbAgUU5WF2GxOo9GDjfTY+4f9
 ilMYcQxJ8XQMFlnrl5kq9gIhAI1HctkGGb0P3O7lGftrpQ9rgbTiV7/R0xJDwSEPfCRCqtK
 IEHqhJtL9vOLdJklbJG+mqqdKOaToG9WjiTxvTVkj9wLujURdNfhQr0c/ON0VRrdI+7hfNl
 z2WKuImTFj6CMvcJ+c1zg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:nANkdvVvvFI=;SwRVfV/BYWF8hY8fTges5xgC/CM
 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
 Ixphj2Or3ysdVKnawPw==

Hi,

Am 13.12.26 um 18:19 schrieb Cheng-Yang Chou:
> From: Stanimir Varbanov <svarbanov@suse.de>
>
> The RP1 I/O controller on the Raspberry Pi 5 has a 12-bit SAR ADC with
> four external inputs and an internal temperature sensor. Add a hwmon
> driver for it.
>
> This is not part of raspberrypi-hwmon: that driver gets its readings
> from the VideoCore firmware through the mailbox interface, while the
> RP1 ADC is a memory-mapped block in RP1 that the kernel drives
> directly. The two share no code.
>
> Signed-off-by: Phil Elwell <phil@raspberrypi.com>
> Signed-off-by: Jonathan Bell <jonathan@raspberrypi.com>
> Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
> Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> ---
>   Documentation/hwmon/index.rst   |   1 +
>   Documentation/hwmon/rp1-adc.rst |  35 +++++
>   MAINTAINERS                     |   2 +
>   drivers/hwmon/Kconfig           |  11 ++
>   drivers/hwmon/Makefile          |   1 +
>   drivers/hwmon/rp1-adc.c         | 243 ++++++++++++++++++++++++++++++++
>   6 files changed, 293 insertions(+)
>   create mode 100644 Documentation/hwmon/rp1-adc.rst
>   create mode 100644 drivers/hwmon/rp1-adc.c
>
> diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.r=
st
> index bfb4c0b198fc..ebd0a7a7c315 100644
> --- a/Documentation/hwmon/index.rst
> +++ b/Documentation/hwmon/index.rst
> @@ -244,6 +244,7 @@ Hardware Monitoring Kernel Drivers
>      q54sj108a2
>      qnap-mcu-hwmon
>      raspberrypi-hwmon
> +   rp1-adc
>      rtq2886b
>      sbrmi
>      sbtsi_temp
> diff --git a/Documentation/hwmon/rp1-adc.rst b/Documentation/hwmon/rp1-a=
dc.rst
> new file mode 100644
> index 000000000000..f9131d65303d
> --- /dev/null
> +++ b/Documentation/hwmon/rp1-adc.rst
> @@ -0,0 +1,35 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +Kernel driver rp1-adc
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +Supported chips:
> +
> +  * Raspberry Pi RP1 (on the Raspberry Pi 5)
> +
> +    Prefix: 'rp1_adc'
> +
> +    Datasheet: https://datasheets.raspberrypi.com/rp1/rp1-peripherals.p=
df
> +
> +Authors:
> +
> +  - Phil Elwell <phil@raspberrypi.com>
> +  - Stanimir Varbanov <svarbanov@suse.de>
> +
> +Description
> +-----------
> +
> +The RP1 I/O controller contains a successive-approximation ADC with 12-=
bit
> +resolution (ENOB 9.5 bits) at 500 kSPS. It has four external inputs and=
 an
> +internal temperature sensor. Each reading starts a single conversion, s=
caled
> +by the voltage of the vref supply.
> +
> +Sysfs entries
> +-------------
> +
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +in[0-3]_input		Voltage of ADC input ain0 to ain3 in millivolts
> +in[0-3]_label		"ain0" to "ain3"
It would be nice to document somewhere if and to which signal ain0 ... 3=
=20
is connected on a Raspberry Pi 5.
> +temp1_input		RP1 die temperature in millidegrees Celsius
> +temp1_label		"RP1 die temp"
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> diff --git a/MAINTAINERS b/MAINTAINERS
> index be47745c7f22..5baefd486a34 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23467,6 +23467,8 @@ M:	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
>   L:	linux-hwmon@vger.kernel.org
>   S:	Maintained
>   F:	Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
> +F:	Documentation/hwmon/rp1-adc.rst
> +F:	drivers/hwmon/rp1-adc.c
>  =20
>   RASPBERRY PI RP1 PCI DRIVER
>   M:	Andrea della Porta <andrea.porta@suse.com>
> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
> index cd1478ada259..03d2e24ca837 100644
> --- a/drivers/hwmon/Kconfig
> +++ b/drivers/hwmon/Kconfig
> @@ -2063,6 +2063,17 @@ config SENSORS_RASPBERRYPI_HWMON
>   	  This driver can also be built as a module. If so, the module
>   	  will be called raspberrypi-hwmon.
>  =20
> +config SENSORS_RP1_ADC
> +	tristate "Raspberry Pi RP1 ADC and temperature sensor"
> +	depends on MISC_RP1 || COMPILE_TEST
> +	help
> +	  If you say yes here you get support for the ADC of the Raspberry
> +	  Pi RP1 I/O controller, as found on the Raspberry Pi 5. It monitors
> +	  four analog inputs and the RP1 die temperature.
> +
> +	  This driver can also be built as a module. If so, the module
> +	  will be called rp1-adc.
> +
>   config SENSORS_SL28CPLD
>   	tristate "Kontron sl28cpld hardware monitoring driver"
>   	depends on MFD_SL28CPLD || COMPILE_TEST
> diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
> index 5aea77255454..38334117b076 100644
> --- a/drivers/hwmon/Makefile
> +++ b/drivers/hwmon/Makefile
> @@ -214,6 +214,7 @@ obj-$(CONFIG_SENSORS_PT5161L)	+=3D pt5161l.o
>   obj-$(CONFIG_SENSORS_PWM_FAN)	+=3D pwm-fan.o
>   obj-$(CONFIG_SENSORS_QNAP_MCU_HWMON)	+=3D qnap-mcu-hwmon.o
>   obj-$(CONFIG_SENSORS_RASPBERRYPI_HWMON)	+=3D raspberrypi-hwmon.o
> +obj-$(CONFIG_SENSORS_RP1_ADC)	+=3D rp1-adc.o
>   obj-$(CONFIG_SENSORS_SBTSI)	+=3D sbtsi_temp.o
>   obj-$(CONFIG_SENSORS_SCH56XX_COMMON)+=3D sch56xx-common.o
>   obj-$(CONFIG_SENSORS_SCH5627)	+=3D sch5627.o
> diff --git a/drivers/hwmon/rp1-adc.c b/drivers/hwmon/rp1-adc.c
> new file mode 100644
> index 000000000000..251d8ef968d1
> --- /dev/null
> +++ b/drivers/hwmon/rp1-adc.c
> @@ -0,0 +1,243 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Driver for the RP1 ADC and temperature sensor
> + *
> + * Copyright (C) 2023 Raspberry Pi Ltd.
> + * Copyright (c) 2025, SUSE.
nit: please decide for one variant of (C)
> + */
> +
> +#include <linux/clk.h>
> +#include <linux/err.h>
> +#include <linux/hwmon.h>
> +#include <linux/io.h>
> +#include <linux/iopoll.h>
> +#include <linux/math64.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm.h>
> +#include <linux/regulator/consumer.h>
> +
> +#define RP1_ADC_CS			0x00
> +#define RP1_ADC_RESULT			0x04
> +#define RP1_ADC_INTE			0x18
> +
> +#define RP1_ADC_RWTYPE_SET		0x2000
> +#define RP1_ADC_RWTYPE_CLR		0x3000
> +
> +#define RP1_ADC_CS_AINSEL_MASK		0x7
> +#define RP1_ADC_CS_AINSEL_SHIFT		12
> +#define RP1_ADC_CS_ERR_STICKY		0x400
> +#define RP1_ADC_CS_ERR			0x200
> +#define RP1_ADC_CS_READY		0x100
> +#define RP1_ADC_CS_START_ONCE		0x4
> +#define RP1_ADC_CS_TS_EN		0x2
> +#define RP1_ADC_CS_EN			0x1
nit: these 6 defines looks like bits and the BIT( .. ) would make it=20
easier to read
> +
> +#define RP1_ADC_TEMP_CHAN		4
> +#define RP1_ADC_RAW_MAX			0xfff
> +
> +struct rp1_adc_data {
> +	void __iomem		*base;
> +	struct clk		*clk;
> +	int			vref_mv;
> +};
> +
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
> +
> +	/* Asserted if the completed conversion had a convergence error */
> +	if (readl(rp1->base + RP1_ADC_CS) & RP1_ADC_CS_ERR)
> +		return -EIO;
> +
> +	regval =3D readl(rp1->base + RP1_ADC_RESULT);
> +	*mv =3D rp1->vref_mv * regval / RP1_ADC_RAW_MAX;
Is it safe to use the whole 32 bit regval? No masking with=20
RP1_ADC_RAW_MAX necessary?
> +
> +	return 0;
> +}
> +
> +static int rp1_adc_read_temp(struct rp1_adc_data *rp1, long *val)
> +{
> +	int ret, mv;
> +
> +	writel(RP1_ADC_CS_TS_EN, rp1->base + RP1_ADC_RWTYPE_SET + RP1_ADC_CS);
This looks like enabling the temperature sensor for every read operation.

So we cannot move this into rp1_adc_hw_init(), rp1_adc_resume(), ...?

> +
> +	ret =3D rp1_adc_read(rp1, RP1_ADC_TEMP_CHAN, &mv);
> +	if (ret)
> +		return ret;
> +
> +	/* T =3D 27 - (ADC_voltage - 0.706)/0.001721 */
> +	*val =3D 27000 - DIV_S64_ROUND_CLOSEST((s64)(mv - 706) * 1000000, 1721=
);
> +
> +	return 0;
> +}
> +
> +static int rp1_adc_hwmon_read(struct device *dev, enum hwmon_sensor_typ=
es type,
> +			      u32 attr, int channel, long *val)
> +{
> +	struct rp1_adc_data *rp1 =3D dev_get_drvdata(dev);
> +	int ret, mv;
> +
> +	switch (type) {
> +	case hwmon_in:
> +		ret =3D rp1_adc_read(rp1, channel, &mv);
> +		if (ret)
> +			return ret;
> +		*val =3D mv;
> +		return 0;
> +	case hwmon_temp:
> +		return rp1_adc_read_temp(rp1, val);
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +}
> +
> +static const char *const rp1_adc_hwmon_in_labels[] =3D {
> +	"ain0", "ain1", "ain2", "ain3",
> +};
> +
> +static int rp1_adc_hwmon_read_string(struct device *dev,
> +				     enum hwmon_sensor_types type, u32 attr,
> +				     int channel, const char **str)
> +{
> +	switch (type) {
> +	case hwmon_in:
> +		*str =3D rp1_adc_hwmon_in_labels[channel];
> +		return 0;
> +	case hwmon_temp:
> +		*str =3D "RP1 die temp";
> +		return 0;
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +}
> +
> +static const struct hwmon_ops rp1_adc_hwmon_ops =3D {
> +	.visible	=3D 0444,
> +	.read		=3D rp1_adc_hwmon_read,
> +	.read_string	=3D rp1_adc_hwmon_read_string,
> +};
> +
> +static const struct hwmon_channel_info * const rp1_adc_hwmon_info[] =3D=
 {
> +	HWMON_CHANNEL_INFO(in,
> +			   HWMON_I_INPUT | HWMON_I_LABEL,
> +			   HWMON_I_INPUT | HWMON_I_LABEL,
> +			   HWMON_I_INPUT | HWMON_I_LABEL,
> +			   HWMON_I_INPUT | HWMON_I_LABEL),
> +	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT | HWMON_T_LABEL),
> +	NULL
> +};
> +
> +static const struct hwmon_chip_info rp1_adc_chip_info =3D {
> +	.ops	=3D &rp1_adc_hwmon_ops,
> +	.info	=3D rp1_adc_hwmon_info,
> +};
> +
> +static void rp1_adc_hw_init(struct rp1_adc_data *rp1)
> +{
> +	/* Disable interrupts */
> +	writel(0, rp1->base + RP1_ADC_INTE);
> +
> +	/* Enable the block, clearing any sticky error */
> +	writel(RP1_ADC_CS_EN | RP1_ADC_CS_ERR_STICKY, rp1->base + RP1_ADC_CS);
> +}
> +
> +static int rp1_adc_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct rp1_adc_data *rp1;
> +	struct device *hwmon;
> +	int ret;
> +
> +	rp1 =3D devm_kzalloc(dev, sizeof(*rp1), GFP_KERNEL);
> +	if (!rp1)
> +		return -ENOMEM;
> +
> +	rp1->base =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(rp1->base))
> +		return PTR_ERR(rp1->base);
> +
> +	rp1->clk =3D devm_clk_get_enabled(dev, NULL);
> +	if (IS_ERR(rp1->clk))
> +		return dev_err_probe(dev, PTR_ERR(rp1->clk), "can't get clock\n");
> +
> +	ret =3D clk_set_rate(rp1->clk, 50000000);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "can't set clock rate\n");
> +
> +	ret =3D devm_regulator_get_enable_read_voltage(dev, "vref");
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "can't get vref voltage\n");
> +
> +	rp1->vref_mv =3D DIV_ROUND_CLOSEST(ret, 1000);
> +
> +	platform_set_drvdata(pdev, rp1);
> +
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
Shouldn't we disable the regulator here?
> +
> +	return 0;
> +}
> +
> +static int rp1_adc_resume(struct device *dev)
> +{
> +	struct rp1_adc_data *rp1 =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret =3D clk_prepare_enable(rp1->clk);
> +	if (ret)
> +		return ret;
> +
> +	/* The registers are lost if RP1 was powered off */
> +	rp1_adc_hw_init(rp1);
> +
> +	return 0;
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(rp1_adc_pm_ops, rp1_adc_suspend, rp1_ad=
c_resume);
> +
> +static const struct of_device_id rp1_adc_match_table[] =3D {
> +	{ .compatible =3D "raspberrypi,rp1-adc", },
> +	{ /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(of, rp1_adc_match_table);
> +
> +static struct platform_driver rp1_adc_driver =3D {
> +	.probe =3D rp1_adc_probe,
> +	.driver =3D {
> +		.name =3D "rp1-adc",
> +		.of_match_table =3D rp1_adc_match_table,
> +		.pm =3D pm_ptr(&rp1_adc_pm_ops),
> +	},
> +};
> +module_platform_driver(rp1_adc_driver);
> +
> +MODULE_DESCRIPTION("RP1 ADC driver");
> +MODULE_AUTHOR("Phil Elwell <phil@raspberrypi.com>");
> +MODULE_AUTHOR("Stanimir Varbanov <svarbanov@suse.de>");
> +MODULE_AUTHOR("Cheng-Yang Chou <cheng-yang.chou@linux.dev>");
> +MODULE_LICENSE("GPL");

