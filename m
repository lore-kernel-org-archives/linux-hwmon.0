Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906190;
	b=aAhlXPZtmqEUtd4Hwh/PJ57Qd82Cv7z8x1vUMBQIPTd2MCYhPLeqljd4MsgnNiMTjCB0
	 H0auQEiZX2/82QgiU2zxtiUlsqeCLQCCr7raDtbOllANRAIaz1FSrn+xNjIab/r8r/OAp
	 r/54sNRB9PRMyH6GWIf36xcO7/pBt14rTeOt289tAMk2goHbAc85kWno0JnqwGOjhDaV/
	 OsTUw7fKJ0oaoxnu1CilC6AFKXVIcLRA1s8lNGJ/kcUfw/pg/xbKgFCxE8JFOBin+c5Sh
	 4vaR9cve0YSP6esF28y2cgaH7/I2NTpnVjjXGkT2R6ISk7/LAnjBaZPWYjIL1GLBbug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906190;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0nSo35mfixshdMf1X5uZNQkgknwJdQQAuyplWyzAiXA=;
	b=BBl/aaWveubMwgSHehB29afDwD1nzlWFMeHB4YhvphrcaSjZHxPYSdnY+NnQt7FDc4k0
	 0m8kuWidHqDIWwEL1tWFkvNNJHoIB2d8TYq1f37HtQFq7p3amK2bU9ZB20+UGHG9FiJh/
	 3mANw7C7AXR0L+at+1ASadC1HZC1WeIhSUQ6oPUNCKNYjzCRdkO1g1ZO+mQQ/ci8AxUrp
	 83rGsxcVC06bZz3tTKIJjSonO/QLkdAsY6Nbaoa1GOOsdWTVEmNncuvB4yQNdymqDUJii
	 nptcyzrOhashadZ7FnufVcYqWQpM7yKIRQwc+3cDwnHSUThjOBk87/ihjkgct+OiakQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvfyYxq7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102C0606A331;
	Thu, 10 Dec 2026 12:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvfyYxq7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B06F61F00936;
	Thu, 10 Dec 2026 12:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906189;
	bh=0nSo35mfixshdMf1X5uZNQkgknwJdQQAuyplWyzAiXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GvfyYxq7E1o2CpsM/Dy+70ZsObbpy66yvIDugB9m+rmYqWa8bvunn+TRMnsvgWs7i
	 +yqWsSbbRexT9JmZPnG/vrAHYJkAYdj9+ftNauuD6JWSaAqsBz22sziCd1XGMkpATY
	 NaYawTAGzI4TyxZL6Lxw8+OWq1d/9v9TwshlYUXHuYRwJiqkJsAhMQjBEr8X0J7Gyq
	 8onLOxWWq4G9JV2SDEwfjQT71i7vK4+8qcigYp54GdSQ+RzRo4wtsOT3x7UymhGVO+
	 60cvx0olPCx9eclJ6ooSPBhjIDeangOHt0k49uhJx+qNBm/VU+/TJ7hh8zKfx224ZD
	 ZmQvSRCChd7FQ==
Message-ID: <sashiko-outbox-261053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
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
Date: Thu, 10 Dec 2026 12:36:29 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] hwmon: (pcf8591) cached state mutated before SMBus transfers
  succeed
- [Medium] hwmon: (pcf8591) unchecked flush read in
  pcf8591_init_client()
- [Low] hwmon: (pcf8591) outdated sysfs path in
  Documentation/hwmon/pcf8591.rst
- [Low] hwmon: (pcf8591) use hwmon_lock() instead of private update_lock
  mutex
- [Low] hwmon: (pcf8591) pcf8591_id reverted from named to positional
  initializer
- [Low] hwmon: (pcf8591) undisclosed OF match table added before DT
  binding
--

commit 798206afb994611a7d0b9f424191c3964692b37e
Author: Miao Tianzhong <3514767322@qq.com>

hwmon: (pcf8591) convert to hwmon_device_register_with_info()

This commit converts the pcf8591 driver to
devm_hwmon_device_register_with_info(), exposing the ADC inputs through
HWMON_CHANNEL_INFO() and keeping the custom out0_* attributes as an extra
attribute group.  It also adds SMBus error checking and an OF match table.

> diff --git a/drivers/hwmon/pcf8591.c b/drivers/hwmon/pcf8591.c
> index ec98e6b66c49b..27baab2053766 100644
> --- a/drivers/hwmon/pcf8591.c
> +++ b/drivers/hwmon/pcf8591.c

[ ... ]

>  struct pcf8591_data {
> -	struct device *hwmon_dev;
> +	/* protects control and aout */
>  	struct mutex update_lock;
> =20
> +	struct i2c_client *client;
> +
>  	u8 control;
>  	u8 aout;
>  };

[Severity: Low]
Can data->update_lock be dropped in favor of hwmon_lock() and
hwmon_unlock()?

hwmon_attr_show() already holds hwdev->lock across pcf8591_read(), so
pcf8591_read_channel() acquires a second nested mutex on every in*_input
read.  Since pcf8591_extra_groups is attached to the hwmon device,
out0_output and out0_enable can serialize with hwmon_lock(dev) and
hwmon_unlock(dev) directly, matching hwmon convention.

[ ... ]

> +static int pcf8591_read_channel(struct pcf8591_data *data, int channel,
> +				long *val)
> +{
> +	u8 value;
> +	int ret;
> +
> +	mutex_lock(&data->update_lock);
> +
> +	if ((data->control & PCF8591_CONTROL_AICH_MASK) !=3D channel) {
> +		data->control =3D (data->control & ~PCF8591_CONTROL_AICH_MASK)
> +				| channel;
> +		ret =3D i2c_smbus_write_byte(data->client, data->control);
> +		if (ret)
> +			goto out;
> +
> +		/*
> +		 * The first byte transmitted after a channel change
> +		 * contains the conversion code of the previous read cycle.
> +		 * FLUSH IT!
> +		 */
> +		ret =3D i2c_smbus_read_byte(data->client);
> +		if (ret < 0)
> +			goto out;
> +	}

[Severity: Medium]
Does updating data->control before the SMBus transfers succeed leave the
cached channel out of sync on error?

If i2c_smbus_write_byte() fails, data->control already holds the requested
channel while the chip stays on the previous one, so the next read skips
reprogramming and silently returns data from the wrong channel.  If the
flush i2c_smbus_read_byte() fails instead, the next read skips the flush
and returns a stale conversion byte.

The same issue occurs in out0_output_store(), where data->aout is updated
before i2c_smbus_write_byte_data() succeeds, leaving out0_output_show()
reporting a value never written to hardware.  Likewise in
out0_enable_store(), mutating PCF8591_CONTROL_AOEF in data->control before
i2c_smbus_write_byte() succeeds leaves out0_enable_show() wrong and
applies the failed bit on subsequent SMBus control writes.

Staging the candidate register value in a local variable and committing it
to data->control or data->aout only after the transfers succeed (while
tracking or invalidating the cached channel if the flush read fails) would
avoid the desync.

[ ... ]

> +static int pcf8591_init_client(struct pcf8591_data *data)
>  {
> -	struct pcf8591_data *data =3D i2c_get_clientdata(client);
> +	int ret;
> =20
>  	data->control =3D PCF8591_INIT_CONTROL;
>  	data->aout =3D PCF8591_INIT_AOUT;
> =20
> -	i2c_smbus_write_byte_data(client, data->control, data->aout);
> +	ret =3D i2c_smbus_write_byte_data(data->client, data->control,
> +					data->aout);
> +	if (ret)
> +		return ret;
> =20
>  	/*
>  	 * The first byte transmitted contains the conversion code of the
>  	 * previous read cycle. FLUSH IT!
>  	 */
> -	i2c_smbus_read_byte(client);
> +	i2c_smbus_read_byte(data->client);
> +
> +	return 0;
>  }

[Severity: Medium]
Should pcf8591_init_client() check the return value of this flush
i2c_smbus_read_byte()?

If the flush read fails during probe, pcf8591_probe() still registers the
device with channel 0 selected in data->control, so the first read of
in0_input skips the channel-change flush and returns a stale conversion
byte.

[ ... ]

> +	hwmon =3D devm_hwmon_device_register_with_info(&client->dev, "pcf8591",
> +						     data,
> +						     &pcf8591_chip_info,
> +						     pcf8591_extra_groups);
> +	return PTR_ERR_OR_ZERO(hwmon);
>  }

[Severity: Low]
Does Documentation/hwmon/pcf8591.rst also need to be updated for the new
sysfs path?

Registering the attributes on the hwmon class device moves in*_input,
out0_enable, out0_output, and name out of /sys/bus/i2c/devices/<0>-<1>/
into /sys/class/hwmon/hwmonX/, but Documentation/hwmon/pcf8591.rst still
documents the old I2C device path.

>  static const struct i2c_device_id pcf8591_id[] =3D {
> -	{ .name =3D "pcf8591" },
> +	{ "pcf8591", 0 },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(i2c, pcf8591_id);

[Severity: Low]
Why does this revert pcf8591_id to a positional initializer with an
explicit zero driver_data?

This undoes 4a9e6a9230c8 ("hwmon: Use named initializers for arrays of
i2c_device_data") and d8a66f3621c2 ("hwmon: Drop explicit initialization
of struct i2c_device_id::driver_data to 0"), and goes against the I2C
convention of using named initializers for struct i2c_device_id entries.

> +static const struct of_device_id pcf8591_of_match[] =3D {
> +	{ .compatible =3D "nxp,pcf8591" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, pcf8591_of_match);
> +
>  static struct i2c_driver pcf8591_driver =3D {
>  	.driver =3D {
> -		.name	=3D "pcf8591",
> +		.name		=3D "pcf8591",
> +		.of_match_table	=3D pcf8591_of_match,
>  	},
>  	.probe		=3D pcf8591_probe,
> -	.remove		=3D pcf8591_remove,
>  	.id_table	=3D pcf8591_id,
>  };

[Severity: Low]
Would it make more sense to split pcf8591_of_match and .of_match_table
into a separate patch after the DT binding?

This adds an undisclosed nxp,pcf8591 compatible string and OF modalias
inside the hwmon API conversion patch, and introduces the match table
before commit "dt-bindings: hwmon: add NXP PCF8591" documents the binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-hwmon-pcf8=
591-v1-v1-0-c68a0f3b769b@qq.com?part=3D1
