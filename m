Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922296;
	b=MlZBhJzZREUysm+IYobii0gn2sfE4ulpK2p41Zi8Ox3vDy4aGdqHHM/WPCGpyK7U7ILk
	 7Mv9fQXaVaKyb9fo/LzbeKhr+gTP5Rl55WSWBGRMmmy645OPyk4aTkSTRj7UpDqCAIJ3o
	 KJcbPcG5QQGSgBPm1WTCN4Gt5hoK60ZKAWnGXrlLxnXxNXXwICy7StsIFfOBwWKY9ZVTB
	 g+t1kIu7I65WDgiKt1CNkOvi8jlPx6rJxSj295bsu6JRDsF0GkiZx+SyLchVEVFKuW7EQ
	 h7ZIXIZ6U4tUOW8JiY2tgEKbgMA1nlGzTqZLlfYABkV56B7yUmPTEM073IT6qGOA3MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922296;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=R+YGvD+QFZOOvmTC7Z6YtAEP4ztDxQaGkPK5hHSe9Y8=;
	b=FsSQBJtHzOD1mRWa9lysBz2EMjfhpA7Mt1GbQuksdC8j5p0+TteKh8fg6CxlG1ito0sb
	 NHEMI6oktE9+pTwDLCrlh6z9gD8tLCXbc04NFcoKJmfdPIrfWfQs/OuCTXb4NZDAWsH9K
	 xIrJb55yVoo8vQj6ccsIR/dre9bqO4ts1zxldyQ+9jztzgS/8fA1spSrIcQDTGSynIPZn
	 7Tn+vbVPZMyv9Ds8tECCgtD+x5REk54lV7Cx7LSZ/iGcSOhRDezRjYW5I7l/YXufIrC58
	 iKN71GgVnM+oTDdVHxKdYVAiST2c+3p7iveILidXBdGG/ItAZA3WEbKbDFjjRTQfkTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=5hpuYJFg;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491C0606A32D
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 17:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 491C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=5hpuYJFg
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id bevVxQPymVK9UbhZaxLpxY; Thu, 10 Dec 2026 17:04:50 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bhZZxaUkvuGcDbhZZxljhk; Thu, 10 Dec 2026 17:04:49 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b1adbb1
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=dZbOZ2KzAAAA:8
 a=aIMHW8DsvfdfgvKVpSYA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=R+YGvD+QFZOOvmTC7Z6YtAEP4ztDxQaGkPK5hHSe9Y8=; b=5hpuYJFgbft73WqYg9FbaPg0LJ
	Xx5IcT2XKPkPa6cmaM2BNzxSIg5vITVfVNUcFHcA/XVlCLziBNqDRBctD9v8y9TyQSgZ0CC7ftN5O
	y5R5yN8HdLAHDV09TW+s/brIIySkecEu6GWSxTvjeJETEdt6GpOhO2dzzOyRxqZG8WJwOgiZDBSwi
	Hi/fzOvJ/H9KDqLFJZkRS9SpDiHKCS9Lu933uukwCdJbbT1n95KoJaDslqTCqtJSz2HGQ2QFL0cih
	RCojYRkXFQ3KH+TSU8biAg4J8dTBRK5Oxx8LYpyhT3whBHAYk/20OTEA//JsvY/60T93jtBgVZ1uw
	eY0Y4kcg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:44272 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbhZY-00000003sik-44aL;
	Thu, 10 Dec 2026 22:34:49 +0530
Date: Thu, 10 Dec 2026 09:04:48 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Miao Tianzhong <3514767322@qq.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aurelien Jarno <aurelien@aurel32.net>, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
Message-ID: <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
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
In-Reply-To: <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbhZY-00000003sik-44aL
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:44272
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 5
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfP6exa5Nko3seDsslVL/FNX9wPuDJ9IOOqOM/NXzB3IkDuPMtp8xxg+ciGh9oA6JOo1LvKOPfmV/EHijnMg6bFr8cLjjnwPdc/T4p1akqu6SABMRgwtp
 NYsrY98r743gcK6MliIrduimFa3IfKYuzSJD5iarx0ObU/225sBsgOEG3NqKkQbU/bpD2xgWkspsvFJtHi5rR+lV8buChwnnhd+GztRq9QKidmSNpXGqjZPX

Hi,

On Thu, Dec 10, 2026 at 08:24:21PM +0800, Miao Tianzhong wrote:
> From: Miao Tianzhong <3514767322@qq.com>
> 
> The pcf8591 driver registers its hwmon device with
> hwmon_device_register() and creates the in*_input attributes by hand on
> the i2c client device, so the attributes are not available in the
> standard /sys/class/hwmon directory.
> 
> Convert the driver to devm_hwmon_device_register_with_info(). The ADC
> channels are described with HWMON_CHANNEL_INFO() and their attributes
> are created by the hwmon core. is_visible() is used to keep the number
> of exposed channels in sync with the input_mode module parameter. The
> custom out0_enable and out0_output attributes are kept as an extra
> attribute group on the hwmon device.
> 
> While converting, check the return value of the initial control byte
> write and of the SMBus helpers. A chip which does not answer now makes
> probe fail instead of registering an unusable device.

Do you have a hardware monitoring use case for this chip ? It is a pure
A/D converter which should really reside in iio. The only reason for it
to exist as hwmon driver is that the IIO subsystem did not exist when the
driver was written.

I would very much prefer a rewrite as IIO driver if that is possible,
and declare the hwmon driver as deprecated / to be removed.

Thanks,
Guenter

> 
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>
> ---
>  drivers/hwmon/pcf8591.c | 335 ++++++++++++++++++++++++++----------------------
>  1 file changed, 182 insertions(+), 153 deletions(-)
> 
> diff --git a/drivers/hwmon/pcf8591.c b/drivers/hwmon/pcf8591.c
> index ec98e6b66c49..27baab205376 100644
> --- a/drivers/hwmon/pcf8591.c
> +++ b/drivers/hwmon/pcf8591.c
> @@ -7,25 +7,25 @@
>  
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>  
> -#include <linux/module.h>
> -#include <linux/init.h>
> -#include <linux/slab.h>
> -#include <linux/i2c.h>
> -#include <linux/mutex.h>
>  #include <linux/err.h>
>  #include <linux/hwmon.h>
> +#include <linux/i2c.h>
> +#include <linux/init.h>
>  #include <linux/kstrtox.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/of.h>
> +#include <linux/slab.h>
>  
>  /* Insmod parameters */
> -
>  static int input_mode;
>  module_param(input_mode, int, 0);
>  MODULE_PARM_DESC(input_mode,
> -	"Analog input mode:\n"
> -	" 0 = four single ended inputs\n"
> -	" 1 = three differential inputs\n"
> -	" 2 = single ended and differential mixed\n"
> -	" 3 = two differential inputs\n");
> +		 "Analog input mode:\n"
> +		 " 0 = four single ended inputs\n"
> +		 " 1 = three differential inputs\n"
> +		 " 2 = single ended and differential mixed\n"
> +		 " 3 = two differential inputs\n");
>  
>  /*
>   * The PCF8591 control byte
> @@ -62,62 +62,146 @@ MODULE_PARM_DESC(input_mode,
>  #define PCF8591_INIT_AOUT	0	/* DAC out = 0 */
>  
>  /* Conversions */
> -#define REG_TO_SIGNED(reg)	(((reg) & 0x80) ? ((reg) - 256) : (reg))
> +static int pcf8591_reg_to_signed(u8 reg)
> +{
> +	return (reg & 0x80) ? reg - 256 : reg;
> +}
>  
>  struct pcf8591_data {
> -	struct device *hwmon_dev;
> +	/* protects control and aout */
>  	struct mutex update_lock;
>  
> +	struct i2c_client *client;
> +
>  	u8 control;
>  	u8 aout;
>  };
>  
> -static void pcf8591_init_client(struct i2c_client *client);
> -static int pcf8591_read_channel(struct device *dev, int channel);
> -
> -/* following are the sysfs callback functions */
> -#define show_in_channel(channel)					\
> -static ssize_t show_in##channel##_input(struct device *dev,		\
> -					struct device_attribute *attr,	\
> -					char *buf)			\
> -{									\
> -	return sprintf(buf, "%d\n", pcf8591_read_channel(dev, channel));\
> -}									\
> -static DEVICE_ATTR(in##channel##_input, S_IRUGO,			\
> -		   show_in##channel##_input, NULL);
> -
> -show_in_channel(0);
> -show_in_channel(1);
> -show_in_channel(2);
> -show_in_channel(3);
> +static int pcf8591_read_channel(struct pcf8591_data *data, int channel,
> +				long *val)
> +{
> +	u8 value;
> +	int ret;
> +
> +	mutex_lock(&data->update_lock);
> +
> +	if ((data->control & PCF8591_CONTROL_AICH_MASK) != channel) {
> +		data->control = (data->control & ~PCF8591_CONTROL_AICH_MASK)
> +				| channel;
> +		ret = i2c_smbus_write_byte(data->client, data->control);
> +		if (ret)
> +			goto out;
> +
> +		/*
> +		 * The first byte transmitted after a channel change
> +		 * contains the conversion code of the previous read cycle.
> +		 * FLUSH IT!
> +		 */
> +		ret = i2c_smbus_read_byte(data->client);
> +		if (ret < 0)
> +			goto out;
> +	}
> +
> +	ret = i2c_smbus_read_byte(data->client);
> +	if (ret < 0)
> +		goto out;
> +	value = ret;
> +
> +	if ((channel == 2 && input_mode == 2) ||
> +	    (channel != 3 && (input_mode == 1 || input_mode == 3)))
> +		*val = 10 * pcf8591_reg_to_signed(value);
> +	else
> +		*val = 10 * value;
> +
> +	ret = 0;
> +out:
> +	mutex_unlock(&data->update_lock);
> +	return ret;
> +}
> +
> +static bool pcf8591_channel_visible(int channel)
> +{
> +	switch (input_mode) {
> +	case 0:	/* four single ended inputs */
> +		return true;
> +	case 3:	/* two differential inputs */
> +		return channel < 2;
> +	default:	/* three differential or mixed inputs */
> +		return channel < 3;
> +	}
> +}
> +
> +static umode_t pcf8591_is_visible(const void *drvdata,
> +				  enum hwmon_sensor_types type,
> +				  u32 attr, int channel)
> +{
> +	if (type != hwmon_in || attr != hwmon_in_input)
> +		return 0;
> +
> +	return pcf8591_channel_visible(channel) ? 0444 : 0;
> +}
> +
> +static int pcf8591_read(struct device *dev, enum hwmon_sensor_types type,
> +			u32 attr, int channel, long *val)
> +{
> +	struct pcf8591_data *data = dev_get_drvdata(dev);
> +
> +	if (type != hwmon_in || attr != hwmon_in_input)
> +		return -EOPNOTSUPP;
> +
> +	return pcf8591_read_channel(data, channel, val);
> +}
> +
> +static const struct hwmon_ops pcf8591_hwmon_ops = {
> +	.is_visible = pcf8591_is_visible,
> +	.read = pcf8591_read,
> +};
> +
> +static const struct hwmon_channel_info * const pcf8591_info[] = {
> +	HWMON_CHANNEL_INFO(in,
> +			   HWMON_I_INPUT,
> +			   HWMON_I_INPUT,
> +			   HWMON_I_INPUT,
> +			   HWMON_I_INPUT),
> +	NULL
> +};
> +
> +static const struct hwmon_chip_info pcf8591_chip_info = {
> +	.ops = &pcf8591_hwmon_ops,
> +	.info = pcf8591_info,
> +};
>  
>  static ssize_t out0_output_show(struct device *dev,
>  				struct device_attribute *attr, char *buf)
>  {
> -	struct pcf8591_data *data = i2c_get_clientdata(to_i2c_client(dev));
> -	return sprintf(buf, "%d\n", data->aout * 10);
> +	struct pcf8591_data *data = dev_get_drvdata(dev);
> +
> +	return sysfs_emit(buf, "%d\n", data->aout * 10);
>  }
>  
>  static ssize_t out0_output_store(struct device *dev,
>  				 struct device_attribute *attr,
>  				 const char *buf, size_t count)
>  {
> +	struct pcf8591_data *data = dev_get_drvdata(dev);
>  	unsigned long val;
> -	struct i2c_client *client = to_i2c_client(dev);
> -	struct pcf8591_data *data = i2c_get_clientdata(client);
> -	int err;
> +	int ret;
>  
> -	err = kstrtoul(buf, 10, &val);
> -	if (err)
> -		return err;
> +	ret = kstrtoul(buf, 10, &val);
> +	if (ret)
> +		return ret;
>  
>  	val /= 10;
>  	if (val > 255)
>  		return -EINVAL;
>  
> +	mutex_lock(&data->update_lock);
>  	data->aout = val;
> -	i2c_smbus_write_byte_data(client, data->control, data->aout);
> -	return count;
> +	ret = i2c_smbus_write_byte_data(data->client, data->control,
> +					data->aout);
> +	mutex_unlock(&data->update_lock);
> +
> +	return ret ? ret : count;
>  }
>  
>  static DEVICE_ATTR_RW(out0_output);
> @@ -125,176 +209,121 @@ static DEVICE_ATTR_RW(out0_output);
>  static ssize_t out0_enable_show(struct device *dev,
>  				struct device_attribute *attr, char *buf)
>  {
> -	struct pcf8591_data *data = i2c_get_clientdata(to_i2c_client(dev));
> -	return sprintf(buf, "%u\n", !(!(data->control & PCF8591_CONTROL_AOEF)));
> +	struct pcf8591_data *data = dev_get_drvdata(dev);
> +
> +	return sysfs_emit(buf, "%u\n",
> +			  !!(data->control & PCF8591_CONTROL_AOEF));
>  }
>  
>  static ssize_t out0_enable_store(struct device *dev,
>  				 struct device_attribute *attr,
>  				 const char *buf, size_t count)
>  {
> -	struct i2c_client *client = to_i2c_client(dev);
> -	struct pcf8591_data *data = i2c_get_clientdata(client);
> +	struct pcf8591_data *data = dev_get_drvdata(dev);
>  	unsigned long val;
> -	int err;
> +	int ret;
>  
> -	err = kstrtoul(buf, 10, &val);
> -	if (err)
> -		return err;
> +	ret = kstrtoul(buf, 10, &val);
> +	if (ret)
> +		return ret;
>  
>  	mutex_lock(&data->update_lock);
>  	if (val)
>  		data->control |= PCF8591_CONTROL_AOEF;
>  	else
>  		data->control &= ~PCF8591_CONTROL_AOEF;
> -	i2c_smbus_write_byte(client, data->control);
> +	ret = i2c_smbus_write_byte(data->client, data->control);
>  	mutex_unlock(&data->update_lock);
> -	return count;
> +
> +	return ret ? ret : count;
>  }
>  
>  static DEVICE_ATTR_RW(out0_enable);
>  
> -static struct attribute *pcf8591_attributes[] = {
> +static struct attribute *pcf8591_extra_attrs[] = {
>  	&dev_attr_out0_enable.attr,
>  	&dev_attr_out0_output.attr,
> -	&dev_attr_in0_input.attr,
> -	&dev_attr_in1_input.attr,
>  	NULL
>  };
>  
> -static const struct attribute_group pcf8591_attr_group = {
> -	.attrs = pcf8591_attributes,
> +static const struct attribute_group pcf8591_extra_group = {
> +	.attrs = pcf8591_extra_attrs,
>  };
>  
> -static struct attribute *pcf8591_attributes_opt[] = {
> -	&dev_attr_in2_input.attr,
> -	&dev_attr_in3_input.attr,
> +static const struct attribute_group *pcf8591_extra_groups[] = {
> +	&pcf8591_extra_group,
>  	NULL
>  };
>  
> -static const struct attribute_group pcf8591_attr_group_opt = {
> -	.attrs = pcf8591_attributes_opt,
> -};
> -
> -/*
> - * Real code
> - */
> -
> -static int pcf8591_probe(struct i2c_client *client)
> -{
> -	struct pcf8591_data *data;
> -	int err;
> -
> -	data = devm_kzalloc_obj(&client->dev, struct pcf8591_data);
> -	if (!data)
> -		return -ENOMEM;
> -
> -	i2c_set_clientdata(client, data);
> -	mutex_init(&data->update_lock);
> -
> -	/* Initialize the PCF8591 chip */
> -	pcf8591_init_client(client);
> -
> -	/* Register sysfs hooks */
> -	err = sysfs_create_group(&client->dev.kobj, &pcf8591_attr_group);
> -	if (err)
> -		return err;
> -
> -	/* Register input2 if not in "two differential inputs" mode */
> -	if (input_mode != 3) {
> -		err = device_create_file(&client->dev, &dev_attr_in2_input);
> -		if (err)
> -			goto exit_sysfs_remove;
> -	}
> -
> -	/* Register input3 only in "four single ended inputs" mode */
> -	if (input_mode == 0) {
> -		err = device_create_file(&client->dev, &dev_attr_in3_input);
> -		if (err)
> -			goto exit_sysfs_remove;
> -	}
> -
> -	data->hwmon_dev = hwmon_device_register(&client->dev);
> -	if (IS_ERR(data->hwmon_dev)) {
> -		err = PTR_ERR(data->hwmon_dev);
> -		goto exit_sysfs_remove;
> -	}
> -
> -	return 0;
> -
> -exit_sysfs_remove:
> -	sysfs_remove_group(&client->dev.kobj, &pcf8591_attr_group_opt);
> -	sysfs_remove_group(&client->dev.kobj, &pcf8591_attr_group);
> -	return err;
> -}
> -
> -static void pcf8591_remove(struct i2c_client *client)
> +static int pcf8591_init_client(struct pcf8591_data *data)
>  {
> -	struct pcf8591_data *data = i2c_get_clientdata(client);
> -
> -	hwmon_device_unregister(data->hwmon_dev);
> -	sysfs_remove_group(&client->dev.kobj, &pcf8591_attr_group_opt);
> -	sysfs_remove_group(&client->dev.kobj, &pcf8591_attr_group);
> -}
> +	int ret;
>  
> -/* Called when we have found a new PCF8591. */
> -static void pcf8591_init_client(struct i2c_client *client)
> -{
> -	struct pcf8591_data *data = i2c_get_clientdata(client);
>  	data->control = PCF8591_INIT_CONTROL;
>  	data->aout = PCF8591_INIT_AOUT;
>  
> -	i2c_smbus_write_byte_data(client, data->control, data->aout);
> +	ret = i2c_smbus_write_byte_data(data->client, data->control,
> +					data->aout);
> +	if (ret)
> +		return ret;
>  
>  	/*
>  	 * The first byte transmitted contains the conversion code of the
>  	 * previous read cycle. FLUSH IT!
>  	 */
> -	i2c_smbus_read_byte(client);
> +	i2c_smbus_read_byte(data->client);
> +
> +	return 0;
>  }
>  
> -static int pcf8591_read_channel(struct device *dev, int channel)
> +static int pcf8591_probe(struct i2c_client *client)
>  {
> -	u8 value;
> -	struct i2c_client *client = to_i2c_client(dev);
> -	struct pcf8591_data *data = i2c_get_clientdata(client);
> +	struct pcf8591_data *data;
> +	struct device *hwmon;
> +	int ret;
>  
> -	mutex_lock(&data->update_lock);
> +	if (!i2c_check_functionality(client->adapter,
> +				     I2C_FUNC_SMBUS_BYTE | I2C_FUNC_SMBUS_BYTE_DATA))
> +		return -EOPNOTSUPP;
>  
> -	if ((data->control & PCF8591_CONTROL_AICH_MASK) != channel) {
> -		data->control = (data->control & ~PCF8591_CONTROL_AICH_MASK)
> -			      | channel;
> -		i2c_smbus_write_byte(client, data->control);
> +	data = devm_kzalloc_obj(&client->dev, struct pcf8591_data);
> +	if (!data)
> +		return -ENOMEM;
>  
> -		/*
> -		 * The first byte transmitted contains the conversion code of
> -		 * the previous read cycle. FLUSH IT!
> -		 */
> -		i2c_smbus_read_byte(client);
> -	}
> -	value = i2c_smbus_read_byte(client);
> +	data->client = client;
> +	mutex_init(&data->update_lock);
>  
> -	mutex_unlock(&data->update_lock);
> +	ret = pcf8591_init_client(data);
> +	if (ret) {
> +		dev_err(&client->dev, "failed to initialize chip: %d\n", ret);
> +		return ret;
> +	}
>  
> -	if ((channel == 2 && input_mode == 2) ||
> -	    (channel != 3 && (input_mode == 1 || input_mode == 3)))
> -		return 10 * REG_TO_SIGNED(value);
> -	else
> -		return 10 * value;
> +	hwmon = devm_hwmon_device_register_with_info(&client->dev, "pcf8591",
> +						     data,
> +						     &pcf8591_chip_info,
> +						     pcf8591_extra_groups);
> +	return PTR_ERR_OR_ZERO(hwmon);
>  }
>  
>  static const struct i2c_device_id pcf8591_id[] = {
> -	{ .name = "pcf8591" },
> +	{ "pcf8591", 0 },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(i2c, pcf8591_id);
>  
> +static const struct of_device_id pcf8591_of_match[] = {
> +	{ .compatible = "nxp,pcf8591" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, pcf8591_of_match);
> +
>  static struct i2c_driver pcf8591_driver = {
>  	.driver = {
> -		.name	= "pcf8591",
> +		.name		= "pcf8591",
> +		.of_match_table	= pcf8591_of_match,
>  	},
>  	.probe		= pcf8591_probe,
> -	.remove		= pcf8591_remove,
>  	.id_table	= pcf8591_id,
>  };
>  
