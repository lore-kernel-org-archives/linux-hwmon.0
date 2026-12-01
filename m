Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145678;
	b=WKX5+Xo8CR1FUASV4IDUfDKaik+dIijs3bnySZgcThTCy4IMg2md+sjhgU15RW9JGIyK
	 E1p0cYf6n25hrBxRRiWtlbhoC4vb1n5VE7xhqVXr8BSnZu79SXuzDcOjn6hP+LzHdIxRU
	 ZP3h3OCeD8q5ZCg69EuWd7PJ634qTMMrrrqso9a8IysxbpLuuPywsU4uCWTHpzUdYHJxU
	 279G6ZOIcjtQ/i9HCcn7GRss18R8PehEz0kAyg3vMujhAmSxt04L63g7UU3R6+M+oWLt9
	 5+4HrRP4tCDWyNWJQyWglYjvq32h7FSuo4DcK8/jRmPoHjr1de6pu4/7bUmgblAffCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145678;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=hXhiaJtsdLv30kC56f50ZlkSfKs1xttWpaHsKyJJjS4=;
	b=w6XpsLYwQJBEM1Itb6u+St4QepebSCwo32dsD0m0SmBK/hU3JEMF/0pQvVIO2ryOckXt
	 of/JtrR/IuFPO64unNi4bXTqUDH5Z4icDJVXsM0kMhpR8cLCVLZ9bEP9UZRNAp5yGzL6W
	 HIcUBHxaT9H8dq/1Zn3f0fr2EmGKDwdQ97lJo7PF+tGlnK4lWDqavUZqA5OvK8PDZHh1B
	 vkoVu2fUEYzvcesIpALS/Vi2W7VMy30S5e4gSRhyojjAm9o02x52s+2PJZK5qv4ND9PFi
	 96Q4FD8PvkIeVI7IQtEUPE7Q0nw2WykrW0dpui0gIAa63Ymq+KqKka4DUQNo/trdDIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=kYa8KAfK;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A739606A32D
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 17:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A739606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=kYa8KAfK
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id YBf0xWbxFVK9UYRXTx4syU; Tue, 01 Dec 2026 17:21:11 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YRXRx9WSuVgiyYRXSxwDmv; Tue, 01 Dec 2026 17:21:10 +0000
X-Authority-Analysis: v=2.4 cv=RPOzH5i+ c=1 sm=1 tr=0 ts=6b0f0207
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8
 a=pGLkceISAAAA:8 a=pbvKIv4MuJJYBU7cV3sA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=hXhiaJtsdLv30kC56f50ZlkSfKs1xttWpaHsKyJJjS4=; b=kYa8KAfK288t
	1htyEQlQuVdmqzNd8eKAg9d1NeUvqUlJItbxxrWV/qU03wvdXQvmQ1LnpXFlZwRcKoQfId262oBmm
	LRnO7gGMiZED6zFdecNhVQPRaf1FmFPMr7AALeC70zVTELi5TY5DNMGHo8tRY2EvxW59t5coYcuKW
	YldG5wc6x2qJwJ9iJJ/ZvVCQ9tYOR545dzwSpsz7HlxPkq7lIOB0RQspSxPC6TeTiDQNG8HAkIE6h
	J3bURucRdVgWQS5vAI22BTswuSdebE/+MdbJ6eETeO9/mvC/85uPKG6ixKTla9k4FiprGdRjPIw+M
	D30TC0s03Tb4GbErBZnOew==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:44534)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYRXP-00000000Rgj-3Usd;
	Tue, 01 Dec 2026 22:51:07 +0530
Message-ID: <a3fb77f9-e4f2-4703-b886-20a7cc01fe08@roeck-us.net>
Date: Tue, 1 Dec 2026 09:21:06 -0800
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
To: Stefan Wahren <wahrenst@gmx.net>,
 Sander Speetjens <sander.speetjens@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Ray Jui <rjui@broadcom.com>,
 Scott Branden <sbranden@broadcom.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
References: <20261126-hwmon-da9091-v5-0-0c3570ba9133@gmail.com>
 <20261126-hwmon-da9091-v5-3-0c3570ba9133@gmail.com>
 <5f4e1e81-27cd-4b43-b7b7-d6de1bba9bda@gmx.net>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <5f4e1e81-27cd-4b43-b7b7-d6de1bba9bda@gmx.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYRXP-00000000Rgj-3Usd
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:44534
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGkjIP5UaIpTgi8oj0q3hQoxJneMntndFPXEZLiL7Qzn/9CBfJQj3dZQe9fwj6M/NY4ldLOhKAVKjmMOlV9VEvzjjhCYA0XFU1MLuI/GiQ3UX/1VPLei
 EwSdJnbUOuFzPu1bR2U3H7tLVwzmGeolW/aUYGbqe2uJwV6q0ucWyvh5E3qLWM6DazJmLcUfKMULn6Tdmyh13QC1soa7DHR8BVliq/i8XsElciObLb0HJQI6

On 12/1/26 05:02, Stefan Wahren wrote:
> Hi Sander,
> 
> Am 26.11.26 um 14:03 schrieb Sander Speetjens:
>> Add a hwmon driver for the PMIC found on the Raspberry Pi 5.
>> The PMIC exposes voltages, currents and temperatures exclusively
>> through the VideoCore firmware mailbox interface (property
>> 0x0003009f).
>>
>> Requires a sufficiently recent Raspberry Pi firmware that
>> implements the structured PMIC ADC property.
>>
>> The driver:
>> - is instantiated at runtime by the raspberrypi-firmware driver
>>    (same pattern as the Pi 5 RTC driver)
>> - reads all channels in a single batch mailbox call
>> - uses a short refresh-on-read cache
>> - exposes the sensors via the standard hwmon sysfs interface
>>
>> Acked-by: Guenter Roeck <linux@roeck-us.net>
>> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
>> ---
>>   Documentation/hwmon/index.rst                  |   1 +
>>   Documentation/hwmon/raspberrypi-pmic-hwmon.rst |  49 ++++
>>   drivers/hwmon/Kconfig                          |  11 +
>>   drivers/hwmon/Makefile                         |   1 +
>>   drivers/hwmon/raspberrypi-pmic-hwmon.c         | 296 +++++++++++++++++++++++++
>>   5 files changed, 358 insertions(+)
>>
>> diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
>> index c9018fb4b009..41b7da5a19ea 100644
>> --- a/Documentation/hwmon/index.rst
>> +++ b/Documentation/hwmon/index.rst
>> @@ -245,6 +245,7 @@ Hardware Monitoring Kernel Drivers
>>      q54sj108a2
>>      qnap-mcu-hwmon
>>      raspberrypi-hwmon
>> +   raspberrypi-pmic-hwmon
>>      sbrmi
>>      sbtsi_temp
>>      sch5627
>> diff --git a/Documentation/hwmon/raspberrypi-pmic-hwmon.rst b/Documentation/hwmon/raspberrypi-pmic-hwmon.rst
>> new file mode 100644
>> index 000000000000..000d85359515
>> --- /dev/null
>> +++ b/Documentation/hwmon/raspberrypi-pmic-hwmon.rst
>> @@ -0,0 +1,49 @@
>> +.. SPDX-License-Identifier: GPL-2.0
>> +
>> +Kernel driver raspberrypi-pmic-hwmon
>> +=======================================
>> +
>> +Supported boards:
>> +
>> +  * Raspberry Pi 5 Model B
>> +  * Raspberry Pi Compute Module 5
>> +  * Raspberry Pi 500
>> +  * Raspberry Pi 500+
>> +
>> +Author: Sander Speetjens <sander.speetjens@gmail.com>
>> +
>> +Description
>> +-----------
>> +
>> +The Raspberry Pi 5 uses a PMIC that monitors supply voltages,
>> +currents and internal temperatures. These sensors are accessed
>> +via the VideoCore firmware mailbox (property 0x0003009f).
>> +
>> +This driver registers with the firmware device at runtime and exposes
>> +the ADC readings through the standard hwmon sysfs interface. All
>> +channels are read in a single mailbox transaction and cached for a
>> +short interval so concurrent or repeated sysfs reads do not generate
>> +excessive firmware traffic.
>> +
>> +Sysfs entries
>> +-------------
>> +
>> +======================= ======================================================
>> +curr[1-12]_input    Current in milliamps
>> +curr[1-12]_label    Current rail name
>> +in[0-13]_input        Voltage in millivolts
>> +in[0-13]_label        Voltage rail name
>> +temp[1-9]_input        Temperature in millidegrees Celsius
>> +temp[1-9]_label        Temperature sensor name
>> +======================= ======================================================
>> +
>> +Current and voltage labels follow the firmware naming (e.g. 3V3_SYS,
>> +VDD_CORE, EXT5V, BATT). Temperature labels are TEMP1–TEMP8 and TEMP_BG
>> +(bandgap reference).
>> +
>> +Notes
>> +-----
>> +
>> +The driver depends on Raspberry Pi firmware that implements the
>> +structured PMIC ADC property (0x0003009f). Older firmware will cause
>> +probe to fail when the property is unavailable.
>> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
>> index bd408fc6f876..58b7dff5e636 100644
>> --- a/drivers/hwmon/Kconfig
>> +++ b/drivers/hwmon/Kconfig
>> @@ -2076,6 +2076,17 @@ config SENSORS_RASPBERRYPI_HWMON
>>         This driver can also be built as a module. If so, the module
>>         will be called raspberrypi-hwmon.
>> +config SENSORS_RASPBERRYPI_PMIC
>> +    tristate "Raspberry Pi PMIC monitor"
>> +    depends on RASPBERRYPI_FIRMWARE || (COMPILE_TEST && !RASPBERRYPI_FIRMWARE)
>> +    help
>> +      If you say yes here you get support for the PMIC
>> +      voltage, current and temperature sensors on the Raspberry Pi 5,
>> +      accessed via the firmware mailbox interface.
>> +
>> +      This driver can also be built as a module. If so, the module
>> +      will be called raspberrypi-pmic-hwmon.
>> +
>>   config SENSORS_SL28CPLD
>>       tristate "Kontron sl28cpld hardware monitoring driver"
>>       depends on MFD_SL28CPLD || COMPILE_TEST
>> diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
>> index dfb6fa4d4492..5dbc6b864f76 100644
>> --- a/drivers/hwmon/Makefile
>> +++ b/drivers/hwmon/Makefile
>> @@ -214,6 +214,7 @@ obj-$(CONFIG_SENSORS_PT5161L)    += pt5161l.o
>>   obj-$(CONFIG_SENSORS_PWM_FAN)    += pwm-fan.o
>>   obj-$(CONFIG_SENSORS_QNAP_MCU_HWMON)    += qnap-mcu-hwmon.o
>>   obj-$(CONFIG_SENSORS_RASPBERRYPI_HWMON)    += raspberrypi-hwmon.o
>> +obj-$(CONFIG_SENSORS_RASPBERRYPI_PMIC) += raspberrypi-pmic-hwmon.o
>>   obj-$(CONFIG_SENSORS_SBTSI)    += sbtsi_temp.o
>>   obj-$(CONFIG_SENSORS_SCH56XX_COMMON)+= sch56xx-common.o
>>   obj-$(CONFIG_SENSORS_SCH5627)    += sch5627.o
>> diff --git a/drivers/hwmon/raspberrypi-pmic-hwmon.c b/drivers/hwmon/raspberrypi-pmic-hwmon.c
>> new file mode 100644
>> index 000000000000..ce1f6bf0d70e
>> --- /dev/null
>> +++ b/drivers/hwmon/raspberrypi-pmic-hwmon.c
>> @@ -0,0 +1,296 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Raspberry Pi 5 PMIC hwmon driver
>> + *
>> + * Reads voltages, currents and temperatures through the VideoCore
>> + * firmware mailbox property
>> + */
>> +
>> +#include <linux/device.h>
>> +#include <linux/err.h>
>> +#include <linux/hwmon.h>
>> +#include <linux/jiffies.h>
>> +#include <linux/module.h>
>> +#include <linux/platform_device.h>
>> +#include <linux/slab.h>
>> +#include <soc/bcm2835/raspberrypi-firmware.h>
>> +
>> +#define RPI_PMIC_NUM_CHANNELS    35    /* 0..34 */
>> +#define RPI_PMIC_CACHE_MS    500
>> +
>> +struct rpi_pmic_data {
>> +    struct rpi_firmware *fw;
>> +    u32 values[RPI_PMIC_NUM_CHANNELS];
>> +    u64 last_update;
>> +};
>> +
>> +struct rpi_pmic_adc_msg {
>> +    __le32 index;
>> +    __le32 length;
>> +    __le32 values[RPI_PMIC_NUM_CHANNELS];
>> +} __packed;
>> +
>> +static const char * const rpi_pmic_labels[RPI_PMIC_NUM_CHANNELS] = {
>> +    /* Currents 0-7 */
>> +    [0]  = "3V7_WL_SW",
>> +    [1]  = "3V3_SYS",
>> +    [2]  = "1V8_SYS",
>> +    [3]  = "DDR_VDD2",
>> +    [4]  = "DDR_VDDQ",
>> +    [5]  = "1V1_SYS",
>> +    [6]  = "0V8_SW",
>> +    [7]  = "VDD_CORE",
>> +    /* Voltages 8-15 */
>> +    [8]  = "3V7_WL_SW",
>> +    [9]  = "3V3_SYS",
>> +    [10] = "1V8_SYS",
>> +    [11] = "DDR_VDD2",
>> +    [12] = "DDR_VDDQ",
>> +    [13] = "1V1_SYS",
>> +    [14] = "0V8_SW",
>> +    [15] = "VDD_CORE",
>> +    /* More currents / voltages */
>> +    [16] = "0V8_AON",
>> +    [17] = "3V3_DAC",
>> +    [18] = "3V3_ADC",
>> +    [19] = "0V8_AON",
>> +    [20] = "3V3_DAC",
>> +    [21] = "3V3_ADC",
>> +    [22] = "HDMI",
>> +    [23] = "HDMI",
>> +    [24] = "EXT5V",
>> +    [25] = "BATT",
>> +    /* Temperatures 26-34 (µ°C) */
>> +    [26] = "TEMP1",
>> +    [27] = "TEMP2",
>> +    [28] = "TEMP3",
>> +    [29] = "TEMP4",
>> +    [30] = "TEMP5",
>> +    [31] = "TEMP6",
>> +    [32] = "TEMP7",
>> +    [33] = "TEMP8",
>> +    [34] = "TEMP_BG",
>> +};
>> +
>> +/* Firmware ADC indices for each hwmon channel */
>> +static const u8 rpi_pmic_curr_idx[] = {
>> +    0, 1, 2, 3, 4, 5, 6, 7, 16, 17, 18, 22
>> +};
>> +
>> +static const u8 rpi_pmic_in_idx[] = {
>> +    8, 9, 10, 11, 12, 13, 14, 15, 19, 20, 21, 23, 24, 25
>> +};
>> +
>> +static const u8 rpi_pmic_temp_idx[] = {
>> +    26, 27, 28, 29, 30, 31, 32, 33, 34
>> +};
>> +
>> +static int rpi_pmic_update(struct rpi_pmic_data *data)
>> +{
>> +    struct rpi_pmic_adc_msg msg = {
>> +        .index  = cpu_to_le32(0),
>> +        .length = cpu_to_le32(RPI_PMIC_NUM_CHANNELS),
>> +    };
>> +    int ret;
>> +    unsigned int i;
>> +
>> +    ret = rpi_firmware_property(data->fw, RPI_FIRMWARE_GET_PMIC_ADC,
>> +                    &msg, sizeof(msg));
>> +    if (ret)
>> +        return ret;
>> +
>> +    /* Sanity-check the response */
>> +    if (le32_to_cpu(msg.length) != RPI_PMIC_NUM_CHANNELS)
>> +        return -EIO;
> Maybe we should log this mismatch once?
>> +
>> +    for (i = 0; i < RPI_PMIC_NUM_CHANNELS; i++)
>> +        data->values[i] = le32_to_cpu(msg.values[i]);
>> +
>> +    data->last_update = get_jiffies_64();
>> +    return 0;
>> +}
>> +
>> +static int rpi_pmic_read(struct device *dev, enum hwmon_sensor_types type,
>> +             u32 attr, int channel, long *val)
>> +{
>> +    struct rpi_pmic_data *data = dev_get_drvdata(dev);
>> +    int ret = 0;
>> +
>> +    if (time_after64(get_jiffies_64(),
>> +             data->last_update + msecs_to_jiffies(RPI_PMIC_CACHE_MS))) {
>> +        ret = rpi_pmic_update(data);
>> +        if (ret)
>> +            goto out;
> In case we don't want to log this case, we can eliminate ret and the goto.

Any error would likely be persistent. The function call is triggered from
userspace. Thus in turn would result in log spam. No log spam, please.

>> +    }
>> +
>> +    switch (type) {
>> +    case hwmon_in:
>> +        *val = data->values[rpi_pmic_in_idx[channel]] / 1000;    /* µV → mV */
>> +        break;
>> +    case hwmon_curr:
>> +        *val = data->values[rpi_pmic_curr_idx[channel]] / 1000;    /* µA → mA */
>> +        break;
>> +    case hwmon_temp:
>> +        *val = data->values[rpi_pmic_temp_idx[channel]] / 1000;    /* µ°C → m°C */
>> +        break;
>> +    default:
>> +        ret = -EOPNOTSUPP;

Missing break;


>> +    }
>> +
>> +out:
>> +    return ret;

That really hurts. Code like that should be forbidden.

>> +}
>> +
>> +static int rpi_pmic_read_string(struct device *dev,
>> +                enum hwmon_sensor_types type, u32 attr,
>> +                int channel, const char **str)
>> +{
>> +    size_t idx;
>> +
>> +    switch (type) {
>> +    case hwmon_in:
>> +        idx = rpi_pmic_in_idx[channel];
>> +        break;
>> +    case hwmon_curr:
>> +        idx = rpi_pmic_curr_idx[channel];
>> +        break;
>> +    case hwmon_temp:
>> +        idx = rpi_pmic_temp_idx[channel];
>> +        break;
>> +    default:
>> +        return -EOPNOTSUPP;
>> +    }
>> +
>> +    *str = rpi_pmic_labels[idx];
>> +    return 0;
>> +}
>> +
>> +static umode_t rpi_pmic_is_visible(const void *data,
>> +                   enum hwmon_sensor_types type,
>> +                   u32 attr, int channel)
>> +{
>> +    switch (type) {
>> +    case hwmon_in:
>> +        if (channel < ARRAY_SIZE(rpi_pmic_in_idx) &&
>> +            (attr == hwmon_in_input || attr == hwmon_in_label))
>> +            return 0444;
>> +        break;
>> +    case hwmon_curr:
>> +        if (channel < ARRAY_SIZE(rpi_pmic_curr_idx) &&
>> +            (attr == hwmon_curr_input || attr == hwmon_curr_label))
>> +            return 0444;
>> +        break;
>> +    case hwmon_temp:
>> +        if (channel < ARRAY_SIZE(rpi_pmic_temp_idx) &&
>> +            (attr == hwmon_temp_input || attr == hwmon_temp_label))
>> +            return 0444;
>> +        break;
>> +    default:
>> +        break;
>> +    }
>> +    return 0;
>> +}
>> +
>> +static const struct hwmon_ops rpi_pmic_ops = {
>> +    .is_visible    = rpi_pmic_is_visible,
>> +    .read        = rpi_pmic_read,
>> +    .read_string    = rpi_pmic_read_string,
>> +};
>> +
>> +static const struct hwmon_channel_info * const rpi_pmic_info[] = {
>> +    HWMON_CHANNEL_INFO(in,
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /*  8 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /*  9 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /* 10 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /* 11 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /* 12 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /* 13 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /* 14 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /* 15 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /* 19 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /* 20 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /* 21 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /* 23 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL,    /* 24 */
>> +               HWMON_I_INPUT | HWMON_I_LABEL    /* 25 */
>> +    ),
>> +    HWMON_CHANNEL_INFO(curr,
>> +               HWMON_C_INPUT | HWMON_C_LABEL,    /*  0 */
>> +               HWMON_C_INPUT | HWMON_C_LABEL,    /*  1 */
>> +               HWMON_C_INPUT | HWMON_C_LABEL,    /*  2 */
>> +               HWMON_C_INPUT | HWMON_C_LABEL,    /*  3 */
>> +               HWMON_C_INPUT | HWMON_C_LABEL,    /*  4 */
>> +               HWMON_C_INPUT | HWMON_C_LABEL,    /*  5 */
>> +               HWMON_C_INPUT | HWMON_C_LABEL,    /*  6 */
>> +               HWMON_C_INPUT | HWMON_C_LABEL,    /*  7 */
>> +               HWMON_C_INPUT | HWMON_C_LABEL,    /* 16 */
>> +               HWMON_C_INPUT | HWMON_C_LABEL,    /* 17 */
>> +               HWMON_C_INPUT | HWMON_C_LABEL,    /* 18 */
>> +               HWMON_C_INPUT | HWMON_C_LABEL    /* 22 */
>> +    ),
>> +    HWMON_CHANNEL_INFO(temp,
>> +               HWMON_T_INPUT | HWMON_T_LABEL,    /* 26 TEMP1 */
>> +               HWMON_T_INPUT | HWMON_T_LABEL,    /* 27 TEMP2 */
>> +               HWMON_T_INPUT | HWMON_T_LABEL,    /* 28 TEMP3 */
>> +               HWMON_T_INPUT | HWMON_T_LABEL,    /* 29 TEMP4 */
>> +               HWMON_T_INPUT | HWMON_T_LABEL,    /* 30 TEMP5 */
>> +               HWMON_T_INPUT | HWMON_T_LABEL,    /* 31 TEMP6 */
>> +               HWMON_T_INPUT | HWMON_T_LABEL,    /* 32 TEMP7 */
>> +               HWMON_T_INPUT | HWMON_T_LABEL,    /* 33 TEMP8 */
>> +               HWMON_T_INPUT | HWMON_T_LABEL    /* 34 TEMP_BG */
>> +    ),
>> +    NULL
>> +};
>> +
>> +static const struct hwmon_chip_info rpi_pmic_chip_info = {
>> +    .ops    = &rpi_pmic_ops,
>> +    .info    = rpi_pmic_info,
>> +};
>> +
>> +static int rpi_pmic_probe(struct platform_device *pdev)
>> +{
>> +    struct device *dev = &pdev->dev;
>> +    struct rpi_pmic_data *data;
>> +    struct rpi_firmware *fw;
>> +    struct device *hwmon_dev;
>> +    int ret;
>> +
>> +    fw = devm_rpi_firmware_get(dev, dev->parent->of_node);
>> +    if (!fw)
>> +        return -EPROBE_DEFER;
>> +
>> +    data = devm_kzalloc(dev, sizeof(*data), GFP_KERNEL);
>> +    if (!data)
>> +        return -ENOMEM;
>> +
>> +    data->fw = fw;
>> +
>> +    ret = rpi_pmic_update(data);
>> +    if (ret)
>> +        return -ENODEV;
> I think it would be helpful to log this case.

Only if you can guarantee that the probe function is never called
on systems not supporting the functionality. Logging noise due to
unsupported devices/systems/chips is not acceptable.

The function returns an error if the rpi_firmware_property() call
fails, which does suggest that the driver may probe even if the
functionality is not supported. That in turn suggests that an error
message here would not be acceptable.

Guenter

>> +
>> +    hwmon_dev =
>> +        devm_hwmon_device_register_with_info(dev,
>> +                             "rpi_pmic", data, &rpi_pmic_chip_info, NULL);
>> +
>> +    return PTR_ERR_OR_ZERO(hwmon_dev);
>> +}
>> +
>> +static const struct platform_device_id rpi_pmic_id[] = {
>> +    { "raspberrypi-pmic-hwmon", },
>> +    { }
>> +};
>> +MODULE_DEVICE_TABLE(platform, rpi_pmic_id);
>> +
>> +static struct platform_driver rpi_pmic_driver = {
>> +    .probe = rpi_pmic_probe,
>> +    .driver = {
>> +        .name = "raspberrypi-pmic-hwmon",
>> +    },
>> +    .id_table = rpi_pmic_id,
>> +};
>> +module_platform_driver(rpi_pmic_driver);
>> +
>> +MODULE_AUTHOR("Sander Speetjens <sander.speetjens@gmail.com>");
>> +MODULE_DESCRIPTION("Raspberry Pi 5 PMIC hwmon driver");
>> +MODULE_LICENSE("GPL");
>>
> 

