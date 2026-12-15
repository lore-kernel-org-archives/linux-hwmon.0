Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313508;
	b=2yCcK43dSQooo0sJyrsw1IjocLNpCTT4Z2tsw9Fitms9wXWCdBTVc1djGmvDYecB8CYv
	 x60PN1gz0qIneYBMA7fdjXOAp4pxO1FgaRLKVZT3XSIxhf2iKuuiJZmTrHKXY1/kj1oB0
	 xHFC0XHgP6xhdCnttOC96igfxXmUUECSNRLpsN+SF5DjIlbS1vyU3HuyOUtlpERv9mVWU
	 wogwTuVGM3GP7UWZq5bVutGaiA6JzsQsVsTLhYI0tXb2qLKnI28ziYZyJu3RI12BxIVrG
	 tDR/GtYjph4jkFSN5pKYOm3icmQyQdO6u4Dlv6T+CMJlmh3B1kbjJhGZxdkXhat2RUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L1Pw8hCncOz4PAWLUB0rDbKEGWFmHQ5EEzsgPjxZN8Y=;
	b=r5Ci+mdRZQ4kHQ7+maqEEUumk1K4SwGdvyYx1U+XrT6Vox/rkbQ3PfLg0jeSkIm2jQPq
	 QLYPgn0l8k8PKFcxr4QJmgDiQpzccvmutqQxVdOUiuQ7VvjKS4gy3MeuJfIEmhNqD2wcV
	 dvtcQYKyboAlxku2QRMnxXCLg9GWqljkednnTmd47kdX4d66zbl3y3vei7eO5Pp3sH6jV
	 h3J78YVrgVdITzEAkQTx5TB4UBiiQVGOnusjnBm/Qn6Zm6q4OJcKLeoZP8gOg/PZq9j/G
	 4Ckm5aeYlmFMAs3zGkS6QOg5a7gHrXD7WppJTXNgfuUFv9sUEUe8EXMNiQ/abRWdHWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Wnyg/Q0J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC78B606A326;
	Tue, 15 Dec 2026 05:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wnyg/Q0J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 236041F00936;
	Tue, 15 Dec 2026 05:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797313508;
	bh=L1Pw8hCncOz4PAWLUB0rDbKEGWFmHQ5EEzsgPjxZN8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wnyg/Q0Jt81vW+zcYKL+IajF082iDlk9HqTXlel6cpjKTjjZ0gnnbQwFpSWZvHJQO
	 gyTrfBtP2nNGiEtYdZlnVv0INbd1yzS5lsVPr/F5t7/JCbKGobXimN9iHljCBO3kZ0
	 vDtfw4cNkReZOpIfiTJBrpgbxFJrd1CUBmoEhdmbQvIuLzRFXECYC66j+NAljRkq2W
	 vCniQR1z0BEFe8q5I0JI2n/c78Tu7JYp4GwHVpCmSUE7o+Mdv0S4RvAoq7J4JLIfIp
	 FwUDRPm6/dliLsyIk+QJFo2pipqBgxI4T0Rs+pz7YpcV9+9IW9o/dXDQUiulGTEUCI
	 6Itt1dlyuHuGA==
Message-ID: <sashiko-outbox-270023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] hwmon: (ds1621) convert to hwmon info API and add
 DT support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-ds1621-v1-v1-2-eefe242a5fb8@qq.com>
References: <20261215-ds1621-v1-v1-0-eefe242a5fb8@qq.com>
 <20261215-ds1621-v1-v1-2-eefe242a5fb8@qq.com>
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
Date: Tue, 15 Dec 2026 05:45:07 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] hwmon: (ds1621) overwriting data->conf drops latched
  transient alarms
- [Medium] hwmon: (ds1621) unlocked read of data->zbits in
  ds1621_write()
- [Medium] hwmon: (ds1621): fixed EEPROM sleep skips NVB polling and
  REG_CONF writes
- [Low] hwmon: (ds1621) partial cache overwrite on I2C error in
  ds1621_update_client()
- [Low] hwmon: (ds1621) extra_groups and private mutex kept in hwmon
  info conversion
- [Low] hwmon: (ds1621) mixes API conversion, DT support, and bug fixes
  in one patch
- [Low] hwmon: (ds1621): unconditional 10-15 ms sleep under locks in
  ds1621_write()
--

commit c794f018d280739a2e7b9943e042b9c613b68544
Author: Miao Tianzhong <3514767322@qq.com>

> hwmon: (ds1621) convert to hwmon info API and add DT support
>
> The ds1621 driver still uses the old hwmon registration API and creates
> its attributes by hand. I converted it to
> devm_hwmon_device_register_with_info(), so the hwmon core now creates the
> temperature attributes. The custom alarms and update_interval attributes
> are still exposed through an extra attribute group; update_interval
> remains hidden on the DS1621 and DS1625, which do not support programmable
> conversion rates.
>
> The driver had no devicetree support either, so I added an of_match_table
> for the supported chips and moved the hwmon name over to the chip type.
> DT users now get the same name as the other instantiation methods.
>
> While working on the conversion I fixed a few smaller issues. The cached
> configuration register was not updated after the driver cleared alarm
> flags, so the alarm attributes could report stale bits. I2C errors during
> probe and in the read/write paths were ignored as well. Writing TH and TL
> in quick succession could also lose the second value while the chip was
> still busy with the EEPROM write; the driver now waits for that write
> cycle to finish.
>
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>

[Severity: Low]
Should this be split into separate patches?

Documentation/hwmon/submitting-patches.rst asks not to mix bug fixes,
cleanups, and new features in a single patch.  Here the hwmon info
conversion, devicetree support, and three bug fixes (alarm cache update,
I2C error handling, and EEPROM write timing) are bundled together, which
makes bisecting and backporting the fixes harder.

> diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
> index 9c4590efee7a7..8c0f991534ac5 100644
> --- a/drivers/hwmon/ds1621.c
> +++ b/drivers/hwmon/ds1621.c

[ ... ]

> @@ -196,11 +214,18 @@ static struct ds1621_data *ds1621_update_client(str=
uct device *dev)
> =20
>  		dev_dbg(&client->dev, "Starting ds1621 update\n");
> =20
> -		data->conf =3D i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
> +		err =3D i2c_smbus_read_byte_data(client, DS1621_REG_CONF);
> +		if (err < 0)
> +			goto unlock;
> +		data->conf =3D err;
> =20
> -		for (i =3D 0; i < ARRAY_SIZE(data->temp); i++)
> -			data->temp[i] =3D i2c_smbus_read_word_swapped(client,
> -							 DS1621_REG_TEMP[i]);
> +		for (i =3D 0; i < ARRAY_SIZE(data->temp); i++) {
> +			err =3D i2c_smbus_read_word_swapped(client,
> +							  DS1621_REG_TEMP[i]);
> +			if (err < 0)
> +				goto unlock;
> +			data->temp[i] =3D err;
> +		}

[Severity: Low]
Can a mid-update I2C error leave data->conf and data->temp[] partially
overwritten with a torn snapshot?

If i2c_smbus_read_word_swapped() fails after data->conf and earlier
data->temp[] entries are updated, data->valid remains true from a prior
update.  If update_interval_store() then increases data->update_interval
before expiry, subsequent reads skip the refresh and return that torn
snapshot.  Staging the reads in local variables and updating the cache
only after all transfers succeed avoids this.

>  		/* reset alarms if necessary */
>  		new_conf =3D data->conf;
>  		if (data->temp[0] > data->temp[1])	/* input > min */
>  			new_conf &=3D ~DS1621_ALARM_TEMP_LOW;
>  		if (data->temp[0] < data->temp[2])	/* input < max */
>  			new_conf &=3D ~DS1621_ALARM_TEMP_HIGH;
> -		if (data->conf !=3D new_conf)
> -			i2c_smbus_write_byte_data(client, DS1621_REG_CONF,
> -						  new_conf);
> +		if (data->conf !=3D new_conf) {
> +			int ret;
> +
> +			ret =3D i2c_smbus_write_byte_data(client, DS1621_REG_CONF,
> +							new_conf);
> +			if (!ret)
> +				data->conf =3D new_conf;
> +		}

[Severity: Medium]
Does updating data->conf =3D new_conf here silently drop latched transient
alarms?

On these chips, THF and TLF in DS1621_REG_CONF are hardware-latched flags
that record threshold crossings between polls (as documented in
Documentation/hwmon/ds1621.rst and sysfs-interface.rst).  Previously,
keeping the pre-clear value in data->conf let the read that triggered the
update report the latched alarm once before the next refresh cleared it.

With this regression, if temperature returns within limits before userspace
polls temp1_min_alarm, temp1_max_alarm, or alarms, the flag is cleared in
both hardware and data->conf before ds1621_read() or alarms_show() reads
it, so userspace always sees 0 and misses the excursion.

[ ... ]

> +	reg =3D DS1621_TEMP_TO_REG(val, data->zbits);
>  	mutex_lock(&data->update_lock);

[Severity: Medium]
Does reading data->zbits before taking data->update_lock in ds1621_write()
introduce a data race with update_interval_store()?

Because update_interval is registered via extra_groups,
update_interval_store() runs without hwdev->lock and updates data->zbits
under data->update_lock:

CPU0                              CPU1
hwmon_attr_store()
  lock(&hwdev->lock)
  ds1621_write()
    read data->zbits              <-- data race (old resolution)
                                  update_interval_store()
                                    lock(&data->update_lock)
                                    write DS1621_REG_CONF
                                    data->zbits =3D 7 - resol
                                    unlock(&data->update_lock)
    lock(&data->update_lock)
    write TH/TL (stale reg)

On DS1631, DS1721, and DS1731, concurrent writes to temp1_min/temp1_max
and update_interval can trigger a KCSAN data race and program TH/TL (and
data->temp[]) quantized with the old resolution.  Computing
DS1621_TEMP_TO_REG() after acquiring data->update_lock (or moving
update_interval into hwmon_chip under hwdev->lock) avoids the race.

> -	data->temp[attr->index] =3D DS1621_TEMP_TO_REG(val, data->zbits);
> -	i2c_smbus_write_word_swapped(data->client, DS1621_REG_TEMP[attr->index],
> -				     data->temp[attr->index]);
> +	err =3D i2c_smbus_write_word_swapped(data->client,
> +					   DS1621_REG_TEMP[index], reg);
> +	if (!err) {
> +		data->temp[index] =3D reg;
> +		/*
> +		 * TH and TL are backed by nonvolatile memory; wait for the
> +		 * EEPROM write cycle (up to 10 ms) so that a following write
> +		 * is not lost while the chip is busy.
> +		 */
> +		usleep_range(10000, 15000);
> +	}
>  	mutex_unlock(&data->update_lock);

[Severity: Medium]
Is a fixed sleep only after TH/TL writes enough to handle the EEPROM busy
window?

On DS1621, DS1625, DS1631, and DS1731, DS1621_REG_CONF writes in
ds1621_init_client(), ds1621_update_client(), and update_interval_store()
also trigger EEPROM write cycles, so a threshold write arriving right
after update_interval_store() can still be ignored by the chip while
data->temp[index] caches the dropped value.  Documentation/hwmon/ds1621.rst
also notes the 10 ms timing is only verified on DS1621.  Polling the
existing DS1621_REG_CONFIG_NVB bit with a timeout (when data->kind !=3D
ds1721) would cover all nonvolatile writes without relying on a fixed
delay.

[Severity: Low]
Does sleeping 10 to 15 ms inside ds1621_write() stall all concurrent sysfs
readers and add unnecessary latency on DS1721?

hwmon_attr_store() holds hwdev->lock across ds1621_write() while
ds1621_write() also holds data->update_lock, so every concurrent
temp1_input, alarm, or threshold read blocks for 10 to 15 ms even when the
cached values are valid.  The sleep also runs on DS1721, which has no NVB
bit or EEPROM-backed thresholds.

[ ... ]

> +static const struct hwmon_channel_info * const ds1621_channel_info[] =3D=
 {
> +	HWMON_CHANNEL_INFO(temp,
> +			   HWMON_T_INPUT | HWMON_T_MIN | HWMON_T_MAX |
> +			   HWMON_T_MIN_ALARM | HWMON_T_MAX_ALARM),
> +	NULL
> +};

[Severity: Low]
Can alarms and update_interval be moved from extra_groups into
HWMON_CHANNEL_INFO(chip, HWMON_C_ALARMS | HWMON_C_UPDATE_INTERVAL)?

Both are standard hwmon_chip attributes in drivers/hwmon/hwmon.c rather
than custom attributes, and ds1621_is_visible() receives drvdata so it can
hide hwmon_chip_update_interval on DS1621 and DS1625 directly.  Moving
them into hwmon_chip lets the driver drop ds1621_groups and its private
data->update_lock in favor of hwmon core's hwdev->lock serialization.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-ds1621-v1-=
v1-0-eefe242a5fb8@qq.com?part=3D2
