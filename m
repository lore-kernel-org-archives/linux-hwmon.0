Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130158;
	b=4uRglfwONTQmX8ry7BSL98lqEz/qZg2HGJJaT02zgQf3V0N7fcpxRzcGesLb3bgDKZ6j
	 /A7KaDfawXZm1binEhzDY7tTzAYK0nlwWB5gegbULH3+iw5+aJDSooMQ7Nig0x0QqFoEu
	 hQMpfByI5xf7XcRHaTKxVWHM6SBebevOIXeoPArdDfYLMdKNSNZTctEHXKJ5lmJLb9COX
	 ZQUK8hio4n8qxQzc39pi/xzySCEyP2Hg1BKYtYnP046DQjJMNcJN+TBRV0viBR2zt8sKS
	 xmwCiLqqu8dU+vHMhI5I5kbPne95bCXUO1VmsW20tOeNYT5C+uBtzmtfDmYwxjO7DXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130158;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=7mOK4o6BN8WmKLHTqC0UgrHlpo9z5052k7RG4lmv86w=;
	b=HeFtA9OGXtMpf72QTfXAs+FaA5Cm1m/txUxCqFEpxwgg5Xu/NXCoB3pI9M5tecrx8b5u
	 dBKUv/QG6FRQfsiNcy3Ma0kfIMTS8Y0opAU0CjEv5nRr7/gg4eM3PdB9AC2B8IEGPpb33
	 hTGUqUoSE7ApxvKByih4MGA5ctExOpmK4/t8bDrp6YN3FjnNoRSjcyYGQe2YI7X2r1kYv
	 NcQNJtEpn4/YUH1HbXdpwksy2D88vfQfXR43kQ1qP/9ZdgeGDAYGg0+QXk7nOqDrS19v+
	 iy672PTILljBHgyfEVaGhSHjdbToZjElrN9/Ln/sxWdzOrYFTvzNxBWdU46C1FUjF/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Xg1e8dh8;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BB7606A329
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 13:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BB7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Xg1e8dh8
DKIM2-Signature:  i=1; m=1; t=1796130155;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:a/usUYl8yZBWcbsrekhpPknjRhxe
   sFsDTud0e6GpN/XczWps/+Ws2L0nOpVhVmruMeQDZrlgJ4CU2V6fIKRX2qDZutj54LiU50iVGf8
   2Gp1YjnNDrhXloDb6N9vfEzy1o04QjoHmDU5VKpPHiD0lBvj8eVPo25fHIx1M7r2LSbeKIv8ZTc
   m4fn5MFofeui9nCDDYTyz9PSnnZY6cAMQbgf+aW5XugNjIJLyDcUmFcS0opVBMQdt5E/MKrN7mk
   OoYv5YG2bdwtJ9Wb4MRJMnHzunLt0wtHnb1oZQjn2Swj6uQg6dmslgGDDXzymaWWLaLN+NkGv1A
   AWB3UqWCK/M1sA==;
Message-Instance:  m=1;
 h=sha256:
   uf5kfV1QB+lpze19Om1b2oSLhKRuXaNSNyc95dvZ1OY=:
   Csr2v0CwCXmSXCMwumJT7TM+KGCRdzwUobD6ghp8HDI=,
  sha512:
   aqctZWFmw8pyXtRbdo9PuKHMpprIOn1V/np0aoY1ySDCX7td62us8ZYi3mwByQnuGaSbG/rvY6AC0Q9q5uNpzw==:
   42KbnFnvrMLODc6c7+3/ryMCWuEOb1hSTVGrhV2AWdu/EBmZxkE9+d/CZ/i4PUxu/Z6vZFcmUqGYbvkjtSY6pg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1796130149; x=1796734949; i=wahrenst@gmx.net;
	bh=7mOK4o6BN8WmKLHTqC0UgrHlpo9z5052k7RG4lmv86w=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Xg1e8dh8ALPN4iJ5m8tL7v6d9OOjExNNld+5JKeVoTrlL2JarBHxgNnV9scjMUwK
	 SdswwJXUhwWLVoo8kmOaV+gPgf6dZUrQBoprWTQyCc1a/FzpfsRuABmlbCxN/AFk1
	 7ihKC4g/iDvJKiNvqxnb5rLhDafhnYrwi+lIJSPbxh6QeIec1DMd+UtiCITf3nFfW
	 Y54a0OtBoIf3OQzlPyr2OozjdLZ8SRl5EK9gQZec+My3jVnbO4ovZYAUyK8FSs9tT
	 X1NX88zragibRoLsAkUnvsN8yoRgsBUUE1ktducIB3b1dFrpWgjPcIJHxYc3Eg0NR
	 6b2sN51ykC4tWxropg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MeU0k-1y6Ko51sVo-00nFsM; Tue, 01
 Dec 2026 14:02:29 +0100
Message-ID: <5f4e1e81-27cd-4b43-b7b7-d6de1bba9bda@gmx.net>
Date: Tue, 1 Dec 2026 14:02:28 +0100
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
Subject: Re: [PATCH v5 3/3] hwmon: add Raspberry Pi PMIC driver
To: Sander Speetjens <sander.speetjens@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
References: <20261126-hwmon-da9091-v5-0-0c3570ba9133@gmail.com>
 <20261126-hwmon-da9091-v5-3-0c3570ba9133@gmail.com>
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
In-Reply-To: <20261126-hwmon-da9091-v5-3-0c3570ba9133@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:8aIJg790cvduUFWqHJLMpXJ99QDBbSVwV6neRpJ0o56vPTBwV08
 xoF56ejMkDTnUs6vJB+ErdZvsv7ya374ky/Bgs8D/dTnQ4vPn5DFEfAz5VLGLsOogQX/xb+
 GMg0BUIsR0rW8DDz1vY1R5Tx/OmjjDBQvoolDLRP78JLa7N5yhDOvABwWfwIvAsEb5U7BrC
 Xets+ox4xPzh0K5eu8sIQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:B0FPiLHLdHA=;GA8+Ul6Yl5evyh2Crwuu8IaR8Ru
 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
 R1Vf+TJ4KWv4WBc9dTZlsposApqohvi54

Hi Sander,

Am 26.11.26 um 14:03 schrieb Sander Speetjens:
> Add a hwmon driver for the PMIC found on the Raspberry Pi 5.
> The PMIC exposes voltages, currents and temperatures exclusively
> through the VideoCore firmware mailbox interface (property
> 0x0003009f).
>
> Requires a sufficiently recent Raspberry Pi firmware that
> implements the structured PMIC ADC property.
>
> The driver:
> - is instantiated at runtime by the raspberrypi-firmware driver
>    (same pattern as the Pi 5 RTC driver)
> - reads all channels in a single batch mailbox call
> - uses a short refresh-on-read cache
> - exposes the sensors via the standard hwmon sysfs interface
>
> Acked-by: Guenter Roeck <linux@roeck-us.net>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---
>   Documentation/hwmon/index.rst                  |   1 +
>   Documentation/hwmon/raspberrypi-pmic-hwmon.rst |  49 ++++
>   drivers/hwmon/Kconfig                          |  11 +
>   drivers/hwmon/Makefile                         |   1 +
>   drivers/hwmon/raspberrypi-pmic-hwmon.c         | 296 +++++++++++++++++=
++++++++
>   5 files changed, 358 insertions(+)
>
> diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.r=
st
> index c9018fb4b009..41b7da5a19ea 100644
> --- a/Documentation/hwmon/index.rst
> +++ b/Documentation/hwmon/index.rst
> @@ -245,6 +245,7 @@ Hardware Monitoring Kernel Drivers
>      q54sj108a2
>      qnap-mcu-hwmon
>      raspberrypi-hwmon
> +   raspberrypi-pmic-hwmon
>      sbrmi
>      sbtsi_temp
>      sch5627
> diff --git a/Documentation/hwmon/raspberrypi-pmic-hwmon.rst b/Documentat=
ion/hwmon/raspberrypi-pmic-hwmon.rst
> new file mode 100644
> index 000000000000..000d85359515
> --- /dev/null
> +++ b/Documentation/hwmon/raspberrypi-pmic-hwmon.rst
> @@ -0,0 +1,49 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +Kernel driver raspberrypi-pmic-hwmon
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +Supported boards:
> +
> +  * Raspberry Pi 5 Model B
> +  * Raspberry Pi Compute Module 5
> +  * Raspberry Pi 500
> +  * Raspberry Pi 500+
> +
> +Author: Sander Speetjens <sander.speetjens@gmail.com>
> +
> +Description
> +-----------
> +
> +The Raspberry Pi 5 uses a PMIC that monitors supply voltages,
> +currents and internal temperatures. These sensors are accessed
> +via the VideoCore firmware mailbox (property 0x0003009f).
> +
> +This driver registers with the firmware device at runtime and exposes
> +the ADC readings through the standard hwmon sysfs interface. All
> +channels are read in a single mailbox transaction and cached for a
> +short interval so concurrent or repeated sysfs reads do not generate
> +excessive firmware traffic.
> +
> +Sysfs entries
> +-------------
> +
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +curr[1-12]_input	Current in milliamps
> +curr[1-12]_label	Current rail name
> +in[0-13]_input		Voltage in millivolts
> +in[0-13]_label		Voltage rail name
> +temp[1-9]_input		Temperature in millidegrees Celsius
> +temp[1-9]_label		Temperature sensor name
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +
> +Current and voltage labels follow the firmware naming (e.g. 3V3_SYS,
> +VDD_CORE, EXT5V, BATT). Temperature labels are TEMP1=E2=80=93TEMP8 and =
TEMP_BG
> +(bandgap reference).
> +
> +Notes
> +-----
> +
> +The driver depends on Raspberry Pi firmware that implements the
> +structured PMIC ADC property (0x0003009f). Older firmware will cause
> +probe to fail when the property is unavailable.
> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
> index bd408fc6f876..58b7dff5e636 100644
> --- a/drivers/hwmon/Kconfig
> +++ b/drivers/hwmon/Kconfig
> @@ -2076,6 +2076,17 @@ config SENSORS_RASPBERRYPI_HWMON
>   	  This driver can also be built as a module. If so, the module
>   	  will be called raspberrypi-hwmon.
>  =20
> +config SENSORS_RASPBERRYPI_PMIC
> +	tristate "Raspberry Pi PMIC monitor"
> +	depends on RASPBERRYPI_FIRMWARE || (COMPILE_TEST && !RASPBERRYPI_FIRMW=
ARE)
> +	help
> +	  If you say yes here you get support for the PMIC
> +	  voltage, current and temperature sensors on the Raspberry Pi 5,
> +	  accessed via the firmware mailbox interface.
> +
> +	  This driver can also be built as a module. If so, the module
> +	  will be called raspberrypi-pmic-hwmon.
> +
>   config SENSORS_SL28CPLD
>   	tristate "Kontron sl28cpld hardware monitoring driver"
>   	depends on MFD_SL28CPLD || COMPILE_TEST
> diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
> index dfb6fa4d4492..5dbc6b864f76 100644
> --- a/drivers/hwmon/Makefile
> +++ b/drivers/hwmon/Makefile
> @@ -214,6 +214,7 @@ obj-$(CONFIG_SENSORS_PT5161L)	+=3D pt5161l.o
>   obj-$(CONFIG_SENSORS_PWM_FAN)	+=3D pwm-fan.o
>   obj-$(CONFIG_SENSORS_QNAP_MCU_HWMON)	+=3D qnap-mcu-hwmon.o
>   obj-$(CONFIG_SENSORS_RASPBERRYPI_HWMON)	+=3D raspberrypi-hwmon.o
> +obj-$(CONFIG_SENSORS_RASPBERRYPI_PMIC) +=3D raspberrypi-pmic-hwmon.o
>   obj-$(CONFIG_SENSORS_SBTSI)	+=3D sbtsi_temp.o
>   obj-$(CONFIG_SENSORS_SCH56XX_COMMON)+=3D sch56xx-common.o
>   obj-$(CONFIG_SENSORS_SCH5627)	+=3D sch5627.o
> diff --git a/drivers/hwmon/raspberrypi-pmic-hwmon.c b/drivers/hwmon/rasp=
berrypi-pmic-hwmon.c
> new file mode 100644
> index 000000000000..ce1f6bf0d70e
> --- /dev/null
> +++ b/drivers/hwmon/raspberrypi-pmic-hwmon.c
> @@ -0,0 +1,296 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Raspberry Pi 5 PMIC hwmon driver
> + *
> + * Reads voltages, currents and temperatures through the VideoCore
> + * firmware mailbox property
> + */
> +
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/hwmon.h>
> +#include <linux/jiffies.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/slab.h>
> +#include <soc/bcm2835/raspberrypi-firmware.h>
> +
> +#define RPI_PMIC_NUM_CHANNELS	35	/* 0..34 */
> +#define RPI_PMIC_CACHE_MS	500
> +
> +struct rpi_pmic_data {
> +	struct rpi_firmware *fw;
> +	u32 values[RPI_PMIC_NUM_CHANNELS];
> +	u64 last_update;
> +};
> +
> +struct rpi_pmic_adc_msg {
> +	__le32 index;
> +	__le32 length;
> +	__le32 values[RPI_PMIC_NUM_CHANNELS];
> +} __packed;
> +
> +static const char * const rpi_pmic_labels[RPI_PMIC_NUM_CHANNELS] =3D {
> +	/* Currents 0-7 */
> +	[0]  =3D "3V7_WL_SW",
> +	[1]  =3D "3V3_SYS",
> +	[2]  =3D "1V8_SYS",
> +	[3]  =3D "DDR_VDD2",
> +	[4]  =3D "DDR_VDDQ",
> +	[5]  =3D "1V1_SYS",
> +	[6]  =3D "0V8_SW",
> +	[7]  =3D "VDD_CORE",
> +	/* Voltages 8-15 */
> +	[8]  =3D "3V7_WL_SW",
> +	[9]  =3D "3V3_SYS",
> +	[10] =3D "1V8_SYS",
> +	[11] =3D "DDR_VDD2",
> +	[12] =3D "DDR_VDDQ",
> +	[13] =3D "1V1_SYS",
> +	[14] =3D "0V8_SW",
> +	[15] =3D "VDD_CORE",
> +	/* More currents / voltages */
> +	[16] =3D "0V8_AON",
> +	[17] =3D "3V3_DAC",
> +	[18] =3D "3V3_ADC",
> +	[19] =3D "0V8_AON",
> +	[20] =3D "3V3_DAC",
> +	[21] =3D "3V3_ADC",
> +	[22] =3D "HDMI",
> +	[23] =3D "HDMI",
> +	[24] =3D "EXT5V",
> +	[25] =3D "BATT",
> +	/* Temperatures 26-34 (=C2=B5=C2=B0C) */
> +	[26] =3D "TEMP1",
> +	[27] =3D "TEMP2",
> +	[28] =3D "TEMP3",
> +	[29] =3D "TEMP4",
> +	[30] =3D "TEMP5",
> +	[31] =3D "TEMP6",
> +	[32] =3D "TEMP7",
> +	[33] =3D "TEMP8",
> +	[34] =3D "TEMP_BG",
> +};
> +
> +/* Firmware ADC indices for each hwmon channel */
> +static const u8 rpi_pmic_curr_idx[] =3D {
> +	0, 1, 2, 3, 4, 5, 6, 7, 16, 17, 18, 22
> +};
> +
> +static const u8 rpi_pmic_in_idx[] =3D {
> +	8, 9, 10, 11, 12, 13, 14, 15, 19, 20, 21, 23, 24, 25
> +};
> +
> +static const u8 rpi_pmic_temp_idx[] =3D {
> +	26, 27, 28, 29, 30, 31, 32, 33, 34
> +};
> +
> +static int rpi_pmic_update(struct rpi_pmic_data *data)
> +{
> +	struct rpi_pmic_adc_msg msg =3D {
> +		.index  =3D cpu_to_le32(0),
> +		.length =3D cpu_to_le32(RPI_PMIC_NUM_CHANNELS),
> +	};
> +	int ret;
> +	unsigned int i;
> +
> +	ret =3D rpi_firmware_property(data->fw, RPI_FIRMWARE_GET_PMIC_ADC,
> +				    &msg, sizeof(msg));
> +	if (ret)
> +		return ret;
> +
> +	/* Sanity-check the response */
> +	if (le32_to_cpu(msg.length) !=3D RPI_PMIC_NUM_CHANNELS)
> +		return -EIO;
Maybe we should log this mismatch once?
> +
> +	for (i =3D 0; i < RPI_PMIC_NUM_CHANNELS; i++)
> +		data->values[i] =3D le32_to_cpu(msg.values[i]);
> +
> +	data->last_update =3D get_jiffies_64();
> +	return 0;
> +}
> +
> +static int rpi_pmic_read(struct device *dev, enum hwmon_sensor_types ty=
pe,
> +			 u32 attr, int channel, long *val)
> +{
> +	struct rpi_pmic_data *data =3D dev_get_drvdata(dev);
> +	int ret =3D 0;
> +
> +	if (time_after64(get_jiffies_64(),
> +			 data->last_update + msecs_to_jiffies(RPI_PMIC_CACHE_MS))) {
> +		ret =3D rpi_pmic_update(data);
> +		if (ret)
> +			goto out;
In case we don't want to log this case, we can eliminate ret and the goto.
> +	}
> +
> +	switch (type) {
> +	case hwmon_in:
> +		*val =3D data->values[rpi_pmic_in_idx[channel]] / 1000;	/* =C2=B5V =
=E2=86=92 mV */
> +		break;
> +	case hwmon_curr:
> +		*val =3D data->values[rpi_pmic_curr_idx[channel]] / 1000;	/* =C2=B5A =
=E2=86=92 mA */
> +		break;
> +	case hwmon_temp:
> +		*val =3D data->values[rpi_pmic_temp_idx[channel]] / 1000;	/* =C2=B5=
=C2=B0C =E2=86=92 m=C2=B0C */
> +		break;
> +	default:
> +		ret =3D -EOPNOTSUPP;
> +	}
> +
> +out:
> +	return ret;
> +}
> +
> +static int rpi_pmic_read_string(struct device *dev,
> +				enum hwmon_sensor_types type, u32 attr,
> +				int channel, const char **str)
> +{
> +	size_t idx;
> +
> +	switch (type) {
> +	case hwmon_in:
> +		idx =3D rpi_pmic_in_idx[channel];
> +		break;
> +	case hwmon_curr:
> +		idx =3D rpi_pmic_curr_idx[channel];
> +		break;
> +	case hwmon_temp:
> +		idx =3D rpi_pmic_temp_idx[channel];
> +		break;
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +
> +	*str =3D rpi_pmic_labels[idx];
> +	return 0;
> +}
> +
> +static umode_t rpi_pmic_is_visible(const void *data,
> +				   enum hwmon_sensor_types type,
> +				   u32 attr, int channel)
> +{
> +	switch (type) {
> +	case hwmon_in:
> +		if (channel < ARRAY_SIZE(rpi_pmic_in_idx) &&
> +		    (attr =3D=3D hwmon_in_input || attr =3D=3D hwmon_in_label))
> +			return 0444;
> +		break;
> +	case hwmon_curr:
> +		if (channel < ARRAY_SIZE(rpi_pmic_curr_idx) &&
> +		    (attr =3D=3D hwmon_curr_input || attr =3D=3D hwmon_curr_label))
> +			return 0444;
> +		break;
> +	case hwmon_temp:
> +		if (channel < ARRAY_SIZE(rpi_pmic_temp_idx) &&
> +		    (attr =3D=3D hwmon_temp_input || attr =3D=3D hwmon_temp_label))
> +			return 0444;
> +		break;
> +	default:
> +		break;
> +	}
> +	return 0;
> +}
> +
> +static const struct hwmon_ops rpi_pmic_ops =3D {
> +	.is_visible	=3D rpi_pmic_is_visible,
> +	.read		=3D rpi_pmic_read,
> +	.read_string	=3D rpi_pmic_read_string,
> +};
> +
> +static const struct hwmon_channel_info * const rpi_pmic_info[] =3D {
> +	HWMON_CHANNEL_INFO(in,
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/*  8 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/*  9 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/* 10 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/* 11 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/* 12 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/* 13 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/* 14 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/* 15 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/* 19 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/* 20 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/* 21 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/* 23 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL,	/* 24 */
> +			   HWMON_I_INPUT | HWMON_I_LABEL	/* 25 */
> +	),
> +	HWMON_CHANNEL_INFO(curr,
> +			   HWMON_C_INPUT | HWMON_C_LABEL,	/*  0 */
> +			   HWMON_C_INPUT | HWMON_C_LABEL,	/*  1 */
> +			   HWMON_C_INPUT | HWMON_C_LABEL,	/*  2 */
> +			   HWMON_C_INPUT | HWMON_C_LABEL,	/*  3 */
> +			   HWMON_C_INPUT | HWMON_C_LABEL,	/*  4 */
> +			   HWMON_C_INPUT | HWMON_C_LABEL,	/*  5 */
> +			   HWMON_C_INPUT | HWMON_C_LABEL,	/*  6 */
> +			   HWMON_C_INPUT | HWMON_C_LABEL,	/*  7 */
> +			   HWMON_C_INPUT | HWMON_C_LABEL,	/* 16 */
> +			   HWMON_C_INPUT | HWMON_C_LABEL,	/* 17 */
> +			   HWMON_C_INPUT | HWMON_C_LABEL,	/* 18 */
> +			   HWMON_C_INPUT | HWMON_C_LABEL	/* 22 */
> +	),
> +	HWMON_CHANNEL_INFO(temp,
> +			   HWMON_T_INPUT | HWMON_T_LABEL,	/* 26 TEMP1 */
> +			   HWMON_T_INPUT | HWMON_T_LABEL,	/* 27 TEMP2 */
> +			   HWMON_T_INPUT | HWMON_T_LABEL,	/* 28 TEMP3 */
> +			   HWMON_T_INPUT | HWMON_T_LABEL,	/* 29 TEMP4 */
> +			   HWMON_T_INPUT | HWMON_T_LABEL,	/* 30 TEMP5 */
> +			   HWMON_T_INPUT | HWMON_T_LABEL,	/* 31 TEMP6 */
> +			   HWMON_T_INPUT | HWMON_T_LABEL,	/* 32 TEMP7 */
> +			   HWMON_T_INPUT | HWMON_T_LABEL,	/* 33 TEMP8 */
> +			   HWMON_T_INPUT | HWMON_T_LABEL	/* 34 TEMP_BG */
> +	),
> +	NULL
> +};
> +
> +static const struct hwmon_chip_info rpi_pmic_chip_info =3D {
> +	.ops	=3D &rpi_pmic_ops,
> +	.info	=3D rpi_pmic_info,
> +};
> +
> +static int rpi_pmic_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct rpi_pmic_data *data;
> +	struct rpi_firmware *fw;
> +	struct device *hwmon_dev;
> +	int ret;
> +
> +	fw =3D devm_rpi_firmware_get(dev, dev->parent->of_node);
> +	if (!fw)
> +		return -EPROBE_DEFER;
> +
> +	data =3D devm_kzalloc(dev, sizeof(*data), GFP_KERNEL);
> +	if (!data)
> +		return -ENOMEM;
> +
> +	data->fw =3D fw;
> +
> +	ret =3D rpi_pmic_update(data);
> +	if (ret)
> +		return -ENODEV;
I think it would be helpful to log this case.
> +
> +	hwmon_dev =3D
> +		devm_hwmon_device_register_with_info(dev,
> +						     "rpi_pmic", data, &rpi_pmic_chip_info, NULL);
> +
> +	return PTR_ERR_OR_ZERO(hwmon_dev);
> +}
> +
> +static const struct platform_device_id rpi_pmic_id[] =3D {
> +	{ "raspberrypi-pmic-hwmon", },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(platform, rpi_pmic_id);
> +
> +static struct platform_driver rpi_pmic_driver =3D {
> +	.probe =3D rpi_pmic_probe,
> +	.driver =3D {
> +		.name =3D "raspberrypi-pmic-hwmon",
> +	},
> +	.id_table =3D rpi_pmic_id,
> +};
> +module_platform_driver(rpi_pmic_driver);
> +
> +MODULE_AUTHOR("Sander Speetjens <sander.speetjens@gmail.com>");
> +MODULE_DESCRIPTION("Raspberry Pi 5 PMIC hwmon driver");
> +MODULE_LICENSE("GPL");
>

