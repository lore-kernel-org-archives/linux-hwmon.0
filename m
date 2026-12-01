Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.130.44.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086605;
	b=KrkwmWAHt7VAvOp75Z3Uc+i1duOuGpwtlfZwSfnZirlufLjtPIa4COrgDEIzM5ToiYJC
	 DPcerXWCsgb67lUEXZwgrLP+qgg8dyXKHzo8LYLdawrJscQqvemTanlkkl/p0wScytFt6
	 UAbQcTTLyfzhJQVy1Y0APAzgAXGMz68hXy/6rsO8fLPxDCJLwvdy0TNYWMM2ras2Nl0Gm
	 KBmpCPC/RYF/V8EsGmHYOR18oHrNnIo250SEDwYn8++3edgOQy3cNOpFbCouhY8g8G6H4
	 xc0V2hyVe3fIepaTxavR7/drAV/J8fWT3/jvm3BOC/SljuX6/nMY3z3nfbNPf7qK3NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086605;
	h=DMARC-Filter:X-MailGates:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=slXnfWFJ7FOnPx/ArOjrPHmotVc3hHj5sWxThjoe5SI=;
	b=lPvsQkMigqfcT9KeG3Y9Xjtf6KlHuqf08dxBQyRZC+TlLrNCbaIKk+Rr2+5o75zvdUTq
	 NO2c/+A/iMaP+yJnk1gbcW7euZja3k6n+p0nOCUXdykCIpfjMknKn0JirWw/j4me2AYaX
	 obfCVi/pvfUO38Z/LU3pxQqhFaqelkZMIPovY+b4m8DV2PDPx89iDTvM7FvZH9WU8IJ2S
	 b+X/LMDDRYE5iRCBUZNkfZXHKWJ1crXfmwbpNhL7Pi/OfDkGqyCf2suRzuxzu18kOWgPb
	 k3rsHkPU3DJgsnQuRQFRIftvZ0CQWKWJUmo/coKNNZvy3rjKzCyktKPC8R51AQTvgdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=richtek.com;
	spf=pass smtp.mailfrom=richtek.com;
	dkim=pass header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=KRffsdUd;
	arc=none smtp.remote-ip=220.130.44.152
Received: from mg.richtek.com (mg.richtek.com [220.130.44.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD103606A31A;
	Tue,  1 Dec 2026 00:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD103606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=richtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=richtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=richtek.com header.i=@richtek.com header.a=rsa-sha256 header.s=richtek header.b=KRffsdUd
X-MailGates: (SIP:2,PASS,NONE)(compute_score:DELIVER,40,3)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=richtek.com;
	s=richtek; t=1796086600;
	bh=slXnfWFJ7FOnPx/ArOjrPHmotVc3hHj5sWxThjoe5SI=; l=11978;
	h=Date:From:To:Subject:Message-ID:MIME-Version;
	b=KRffsdUd2Ft8ObI6SquJG6dCD8xqN8MJOqW1/BGGmS5tjBO+uS00gljKzqv2mzxU0
	 udR8sRLHkH04ncWX6a/JckGmOPVvlV8EIMHkA2ox3ssJ9U2J75uGXylmXpmENhxNmY
	 dPgjqLhPlMYgESV+qEKEqNS/xzMO+y81w25Lk5iz5zGwMoCGwoTTTs62+5rX/5Xsy5
	 wHKURqQN43rzpGiHfwO6GvwQEXxWQYof489s1CAa1YgZ86ghyO20gytNILegVVezQh
	 +i39HwxiY1fhhB35i3F6tdfjVewBg9eWmndkYeqxVQ8WJp7DifFpHC3Gms61mm3Xzm
	 0rV3fVjFv+TcQ==
Received: from 192.168.10.46
	by mg.richtek.com with MailGates ESMTPS Server V6.0(2325303:0:AUTH_RELAY)
	(envelope-from <cy_huang@richtek.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256); Tue, 01 Dec 2026 08:55:09 +0800 (CST)
Received: from ex3.rt.l (192.168.10.70) by ex5.rt.l (192.168.10.46) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.53; Tue, 1 Dec
 2026 08:55:09 +0800
Received: from ex5.rt.l (192.168.10.46) by ex3.rt.l (192.168.10.70) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.26; Tue, 1 Dec
 2026 08:55:08 +0800
Received: from git-send.richtek.com (192.168.10.154) by ex5.rt.l
 (192.168.10.45) with Microsoft SMTP Server id 15.2.2562.53 via Frontend
 Transport; Tue, 1 Dec 2026 08:55:08 +0800
Date: Tue, 1 Dec 2026 08:55:08 +0800
From: ChiYuan Huang <cy_huang@richtek.com>
To: Guenter Roeck <linux@roeck-us.net>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>, Sanman Pradhan
	<psanman@juniper.net>, Ashish Yadav <ashish.yadav@infineon.com>, "Matti
 Vaittinen" <mazziesaccount@gmail.com>, Colin Huang <u8813345@gmail.com>,
	Vincent Jardin <vjardin@free.fr>, Nuno =?iso-8859-1?Q?S=E1?=
	<nuno.sa@analog.com>, Abdurrahman Hussain <abdurrahman@nexthop.ai>, "Ziming
 Zhu" <ziming.zhu@silergycorp.com>, Carlos Jones Jr
	<carlosjr.jones@analog.com>, Wensheng Wang <wenswang@yeah.net>, Charles Hsu
	<hsu.yungteng@gmail.com>, Brian Chiang <chiang.brian@inventec.com>,
	<oliver_tai@richtek.com>, <lucas_tsai@richtek.com>,
	<linux-hwmon@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] hwmon: (pmbus/rtq2886b) Add driver for Richtek
 RTQ2886B
Message-ID: <aw4a7J700yof7C3D@git-send.richtek.com>
References: <cover.1796005535.git.cy_huang@richtek.com>
 <a38945fe8ff955a9585b273f2a5a8f0b52c001d0.1796005535.git.cy_huang@richtek.com>
 <5f8a702d-34f5-4a92-aa1e-52d1be970ace@roeck-us.net>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <5f8a702d-34f5-4a92-aa1e-52d1be970ace@roeck-us.net>

On Sun, Nov 29, 2026 at 08:31:58PM -0800, Guenter Roeck wrote:
> On 11/29/26 19:01, cy_huang@richtek.com wrote:
> > From: ChiYuan Huang <cy_huang@richtek.com>
> > 
> > Add a PMBus driver for the Richtek RTQ2886B single-output
> > synchronous buck regulator.
> > 
> > The RTQ2880B and RTQ2882B are register-compatible derivatives of
> > the RTQ2886B and are supported by the same driver.
> > 
> > Signed-off-by: ChiYuan Huang <cy_huang@richtek.com>
> > ---
> >   Documentation/hwmon/index.rst    |   1 +
> >   Documentation/hwmon/rtq2886b.rst |  54 ++++++++++++++
> >   MAINTAINERS                      |   8 +++
> >   drivers/hwmon/pmbus/Kconfig      |  19 +++++
> >   drivers/hwmon/pmbus/Makefile     |   1 +
> >   drivers/hwmon/pmbus/rtq2886b.c   | 117 +++++++++++++++++++++++++++++++
> >   6 files changed, 200 insertions(+)
> >   create mode 100644 Documentation/hwmon/rtq2886b.rst
> >   create mode 100644 drivers/hwmon/pmbus/rtq2886b.c
> > 
> > diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
> > index 199ca79621e9..ca8f30a48695 100644
> > --- a/Documentation/hwmon/index.rst
> > +++ b/Documentation/hwmon/index.rst
> > @@ -240,6 +240,7 @@ Hardware Monitoring Kernel Drivers
> >      q54sj108a2
> >      qnap-mcu-hwmon
> >      raspberrypi-hwmon
> > +   rtq2886b
> >      sbrmi
> >      sbtsi_temp
> >      sch5627
> > diff --git a/Documentation/hwmon/rtq2886b.rst b/Documentation/hwmon/rtq2886b.rst
> > new file mode 100644
> > index 000000000000..91e65e346376
> > --- /dev/null
> > +++ b/Documentation/hwmon/rtq2886b.rst
> > @@ -0,0 +1,54 @@
> > +.. SPDX-License-Identifier: GPL-2.0-only
> > +
> > +====================================
> > +Kernel driver rtq2886b
> > +====================================
> > +
> > +Supported chips:
> > +  * Richtek RTQ2886B
> > +  * Richtek RTQ2882B
> > +  * Richtek RTQ2880B
> > +
> 
> Are there only "B" variants ? No RTQ2886A or chips without trailing letter ?
> 
The RTQ288x family currently consists of A and B variants.

Only the B variants implement a PMBus interface and are therefore
supported by this driver. The corresponding A variants support analog
control only and do not provide PMBus functionality.

I'll clarify this in the documentation.
> > +    Prefix: 'rtq2886b'
> > +
> > +    Addresses scanned: -
> > +
> > +Author: ChiYuan Huang <cy_huang@richtek.com>
> > +
> > +Description
> > +-----------
> > +
> > +The RTQ2886B is a single-output synchronous buck regulator with a PMBus
> > +interface. It exposes voltage, current, power, and temperature telemetry through
> > +the standard PMBus hwmon interface.
> > +
> > +The primary difference among the devices in this series is their maximum load
> > +current capability. The RTQ2880B, RTQ2882B, and RTQ2886B support maximum load
> > +currents of 20 A, 16 A, and 8 A, respectively.
> > +
> > +Sysfs entries
> > +-------------
> > +
> > +======================= =======================================================
> > +curr1_crit		Critical output current limit
> > +curr1_crit_alarm	Output current critical alarm
> > +curr1_input		Measured output current
> > +curr1_label		"iout1"
> > +
> > +in1_alarm		Input voltage alarm
> > +in1_input		Measured input voltage
> > +in1_label		"vin"
> > +
> > +in2_alarm		Output voltage alarm
> > +in2_input		Measured output voltage
> > +in2_label		"vout1"
> > +in2_rated_max           Maximum rated output voltage
> > +in2_rated_min           Minimum rated output voltage
> > +
> > +power1_input		Measured output power
> > +power1_label		"pout1"
> > +
> > +temp1_alarm             Temperature alarm
> > +temp1_input		Measured chip temperature
> > +======================= =======================================================
> > +
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 84cb98ef4c49..0bc9ee8c2b9d 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -24074,6 +24074,14 @@ F:	include/linux/rhashtable.h
> >   F:	lib/rhashtable.c
> >   F:	lib/test_rhashtable.c
> > +RICHTEK RTQ2886B HARDWARE MONITOR DRIVER
> > +M:	ChiYuan Huang <cy_huang@richtek.com>
> > +L:	linux-hwmon@vger.kernel.org
> > +S:	Maintained
> > +F:	Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml
> > +F:	Documentation/hwmon/rtq2886b.rst
> > +F:	drivers/hwmon/pmbus/rtq2886b.c
> > +
> >   RICOH R5C592 MEMORYSTICK DRIVER
> >   M:	Maxim Levitsky <maximlevitsky@gmail.com>
> >   S:	Maintained
> > diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
> > index fd6641316454..876e389a7ec9 100644
> > --- a/drivers/hwmon/pmbus/Kconfig
> > +++ b/drivers/hwmon/pmbus/Kconfig
> > @@ -728,6 +728,25 @@ config SENSORS_Q54SJ108A2
> >   	  This driver can also be built as a module. If so, the module will
> >   	  be called q54sj108a2.
> > +config SENSORS_RTQ2886B
> > +	tristate "Richtek RTQ2886B"
> > +	help
> > +	  If you say yes here, you get hardware monitoring support for the
> > +	  Richtek RTQ2886B and compatible PMBus regulators.
> > +
> > +	  This driver can also be built as a module. If so, the module will
> > +	  be called rtq2886b.
> > +
> > +config SENSORS_RTQ2886B_REGULATOR
> > +	bool "Regulator support for Richtek RTQ2886B and compatible devices"
> > +	depends on SENSORS_RTQ2886B && REGULATOR
> > +	help
> > +	  If you say yes here, the driver registers a regulator device for
> > +	  the Richtek RTQ2886B through the PMBus regulator framework.
> > +
> > +	  This allows the regulator output to be controlled through the
> > +	  regulator subsystem.
> > +
> >   config SENSORS_STEF48H28
> >   	tristate "ST STEF48H28"
> >   	help
> > diff --git a/drivers/hwmon/pmbus/Makefile b/drivers/hwmon/pmbus/Makefile
> > index b67ec382328e..88fbde32f212 100644
> > --- a/drivers/hwmon/pmbus/Makefile
> > +++ b/drivers/hwmon/pmbus/Makefile
> > @@ -67,6 +67,7 @@ obj-$(CONFIG_SENSORS_PLI1209BC)	+= pli1209bc.o
> >   obj-$(CONFIG_SENSORS_PM6764TR)	+= pm6764tr.o
> >   obj-$(CONFIG_SENSORS_PXE1610)	+= pxe1610.o
> >   obj-$(CONFIG_SENSORS_Q54SJ108A2)	+= q54sj108a2.o
> > +obj-$(CONFIG_SENSORS_RTQ2886B)	+= rtq2886b.o
> >   obj-$(CONFIG_SENSORS_STEF48H28)	+= stef48h28.o
> >   obj-$(CONFIG_SENSORS_SQ24860)	+= sq24860.o
> >   obj-$(CONFIG_SENSORS_STPDDC60)	+= stpddc60.o
> > diff --git a/drivers/hwmon/pmbus/rtq2886b.c b/drivers/hwmon/pmbus/rtq2886b.c
> > new file mode 100644
> > index 000000000000..f197cbac4d97
> > --- /dev/null
> > +++ b/drivers/hwmon/pmbus/rtq2886b.c
> > @@ -0,0 +1,117 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/*
> > + * Hardware monitoring driver for Richtek RTQ2886B
> > + *
> > + * Copyright (C) 2026 Richtek Technology Corp.
> > + */
> > +
> > +#include <linux/errno.h>
> > +#include <linux/i2c.h>
> > +#include <linux/kernel.h>
> > +#include <linux/module.h>
> > +#include "pmbus.h"
> > +
> > +#define RTQ2886B_PMBUS_VOUT_MIN	0x2B
> > +#define RTQ2886B_ONOFF_DEFAULT	0x1E
> > +#define RTQ2886B_N_VOLTS	65535
> > +#define RTQ2886B_STEP_UV	(1000000 / 1024)
> > +#define RICHTEK_MFR_ID		"RT"
> > +#define RICHTEK_MFR_ID_LEN	(sizeof(RICHTEK_MFR_ID) - 1)
> > +
> > +#if IS_ENABLED(CONFIG_SENSORS_RTQ2886B_REGULATOR)
> > +static const struct regulator_desc rtq2886b_reg_desc[] = {
> > +	PMBUS_REGULATOR_STEP_ONE("regulator", RTQ2886B_N_VOLTS, RTQ2886B_STEP_UV, 0),
> > +};
> > +#endif
> > +
> > +static int rtq2886b_read_word_data(struct i2c_client *i2c, int page, int phase, int reg)
> > +{
> > +	switch (reg) {
> > +	case PMBUS_MFR_VOUT_MIN:
> > +		return pmbus_read_word_data(i2c, page, phase, RTQ2886B_PMBUS_VOUT_MIN);
> > +	case PMBUS_MFR_VOUT_MAX:
> > +		return pmbus_read_word_data(i2c, page, phase, PMBUS_VOUT_MAX);
> > +	default:
> > +		return -ENODATA;
> > +	}
> > +}
> > +
> > +static int rtq2886b_identify(struct i2c_client *i2c, struct pmbus_driver_info *info)
> > +{
> > +	/*
> > +	 * The device powers up with PMBUS_ON_OFF_CONFIG configured for
> > +	 * hardware control. Configure it for PMBus-controlled operation
> > +	 * to allow regulator output enable/disable management.
> > +	 */
> > +	return pmbus_write_byte_data(i2c, 0, PMBUS_ON_OFF_CONFIG, RTQ2886B_ONOFF_DEFAULT);
> 
> As the function name suggests, the identify function is supposed
> to _identify_ a chip, not to configure it.
> 
> Please move this code into the probe function, or alternatively
> rename the function to rtq2886b_configure() or similar and call
> it from the probe function.
> 
Agreed.

The PMBUS_ON_OFF_CONFIG programming will be moved to the probe()
function and the identify() callback will be removed.
> > +}
> > +
> > +static const struct pmbus_driver_info rtq2886b_info = {
> > +	.pages = 1,
> > +	.format[PSC_VOLTAGE_IN] = linear,
> > +	.format[PSC_VOLTAGE_OUT] = linear,
> > +	.format[PSC_CURRENT_OUT] = linear,
> > +	.format[PSC_POWER] = linear,
> > +	.format[PSC_TEMPERATURE] = linear,
> > +	.func[0] = PMBUS_HAVE_VIN | PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT | PMBUS_HAVE_POUT |
> > +		   PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_VOUT | PMBUS_HAVE_STATUS_IOUT |
> > +		   PMBUS_HAVE_STATUS_INPUT | PMBUS_HAVE_STATUS_TEMP,
> > +	.read_word_data = rtq2886b_read_word_data,
> > +	.identify = rtq2886b_identify,
> > +#if IS_ENABLED(CONFIG_SENSORS_RTQ2886B_REGULATOR)
> > +	.num_regulators = ARRAY_SIZE(rtq2886b_reg_desc),
> > +	.reg_desc = rtq2886b_reg_desc,
> > +#endif
> > +	.have_pmbus_revision = true,
> > +	.pmbus_revision = PMBUS_REV_14,
> > +};
> > +
> > +static int rtq2886b_probe(struct i2c_client *i2c)
> > +{
> > +	u8 buf[I2C_SMBUS_BLOCK_MAX + 1] = {};
> > +	struct device *dev = &i2c->dev;
> > +	struct pmbus_driver_info *info;
> > +	int ret;
> > +
> > +	ret = pmbus_read_smbus_i2c_block_data(i2c, PMBUS_MFR_ID, buf);
> > +	if (ret < 0)
> > +		return dev_err_probe(dev, ret, "Failed to read MFR_ID\n");
> > +
> > +	buf[ret] = '\0';
> > +
> > +	if (ret != RICHTEK_MFR_ID_LEN || strncmp(buf, RICHTEK_MFR_ID, RICHTEK_MFR_ID_LEN))
> > +		return dev_err_probe(dev, -ENODEV, "Expected MFR_ID 'RT', got %s\n", buf);
> 
> '%*pE' or similar instead of '%s' might be safer here since it is not known if the
> manufacturer ID is printable, and it would avoid the need to add the '\0' string
> terminator.
> 
> Either case, just checking the manufacturer ID is an exceptionally weak validation.
> If there is no means to check the device ID, you might as well drop it.
> 
Agreed.

The manufacturer ID only identifies Richtek devices and does not
provide sufficient validation of the actual device type. I'll remove
the MFR_ID validation logic entirely.
> > +
> > +	info = devm_kmemdup(dev, &rtq2886b_info, sizeof(*info), GFP_KERNEL);
> > +	if (!info)
> > +		return -ENOMEM;
> 
> rtq2886b_info is not modified, so I don't immediately see why it would be necessary
> to copy rtq2886b_info.
> 
The original implementation was based on the assumption that the PMBus
core may modify struct pmbus_driver_info during probe, which is why a
private copy was allocated.

Following your suggestion, I'll remove the allocation and pass
rtq2886b_info directly to pmbus_do_probe().
> > +
> > +	return pmbus_do_probe(i2c, info);
> > +}
> > +
> > +static const struct i2c_device_id rtq2886b_id[] = {
> > +	{ "rtq2886b" },
> 
> 	.name = "rtq2886b"
> 
> as suggested by Sashiko, please.
> 
Sure, I'll update the i2c_device_id entry to use designated
initializers.
> Thanks,
> Guenter
> 
> > +	{ }
> > +};
> > +MODULE_DEVICE_TABLE(i2c, rtq2886b_id);
> > +
> > +static const struct of_device_id rtq2886b_of_match[] = {
> > +	{ .compatible = "richtek,rtq2886b" },
> > +	{ }
> > +};
> > +MODULE_DEVICE_TABLE(of, rtq2886b_of_match);
> > +
> > +static struct i2c_driver rtq2886b_driver = {
> > +	.driver = {
> > +		.name = "rtq2886b",
> > +		.of_match_table = rtq2886b_of_match,
> > +	},
> > +	.probe = rtq2886b_probe,
> > +	.id_table = rtq2886b_id,
> > +};
> > +module_i2c_driver(rtq2886b_driver);
> > +
> > +MODULE_AUTHOR("ChiYuan Huang <cy_huang@richtek.com>");
> > +MODULE_DESCRIPTION("PMBus driver for Richtek RTQ2886B");
> > +MODULE_LICENSE("GPL");
> > +MODULE_IMPORT_NS("PMBUS");
> 
