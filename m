Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165924;
	b=O8XACvZBHsQ4es0JyhhsYQ9Cq715kCRbmqXgrATLK1vO1F/Rn17ZTmNUEcx5f3p3y/Pc
	 rg3GKDlNK7M1RPSruq0uhaK+LJcXuFNruXcZ9gYqDfOBL4okHxikevq1zspy5O2hzlIJS
	 23fgtGf/7ThFbCUlCbdoF1jD9XATJAcmhdgK2uk1gIOWLkIEqwMcV4exGuIkjt/Ao62DE
	 x+nUHFU2SQLGjfp6D9QLewlSUygKXQuTa+zQuDqukjd0UPD+fBtXNeEwNODZf7MT7B9mD
	 /0XJG9oXxh+Y6hPbrzy4yd2YZ+smRcegvV3Qvz5/Cxz4JTxfma6bW1Qy5pZed4bWigg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AOrmuzf4aizSCquDIQMbA5tJODMv14p1ib05z2ELsGQ=;
	b=fDljD0PLhul8NHOvOKUEYhJwDCkg+6vCD3utE7F0Vbe0H4A9Xd3u981ZAD9Q8dS8yjcp
	 HG5/9HlkHX8S35i67Wl2iQ62bhoaz3ATapcWNqr5nJhBw3L/1soSV5s/PDxXJfSe0Vjse
	 VbMGeYunDdITsBbZSI8g2EFfrmM98fw02tQcGKypEAPqjfeXtgUHXBK1UfGBjV0vTsiof
	 k4ZBYMrJIrOhD/la01RWf521fuWaBftkQ2jDXaj+2AKbFolyMsNU+Vd8+LVNjmFwF65h9
	 5uDR8q7IuBLWO4RLoBTU963PmTAHTBwCsdTnZwoAoGQTGlIJj+TzrA22TR8wqXoWMXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tm96nqIs;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749E5606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 12:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 749E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tm96nqIs
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so3742301eec.0
        for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 04:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165922; x=1797770722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AOrmuzf4aizSCquDIQMbA5tJODMv14p1ib05z2ELsGQ=;
        b=Tm96nqIs9vAgsL+gkQckD1v+GYWeSZzmZ0FnU9rmPjHCsDvOGGbJ7MHsGR8bCNDaAo
         ntFbJBSLaNF8f18RxUb+Jam3dq3FsKsHGVX5MesLF32f/2pL+8gCFYAf9pkY5ENFmusa
         nc1hEXyc0SnhDkQxT9MShiNQk66sG0sBxM1h5HYZe0AoPU9XoEYifYEN+5ylY+BgjK1E
         SkqQJr3SWwuin2Ze03fhd8LigJPuWGPZVB3BfXlJ1Wo3jFfrG/8Ttb/ofxqOaVcnrrCa
         mjPX9fmYd3eC1vItcSiLJiYtSxaBw/+TKeXu+hEk/avQIG371tIzdlGFMJq+4+3jTWOD
         KNYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165922; x=1797770722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AOrmuzf4aizSCquDIQMbA5tJODMv14p1ib05z2ELsGQ=;
        b=swau6A5NBjtBTK0dp5w0U3/HW6jpeTv7Y/gv7yGy+aA2RtMAHbl2F5oK236Q891Xuw
         8kjgS+dw7bCXM6t3FxNU26AiMcJ6rhE8EszgqT8lWiN5aymYxfhjHb9Z7IBCZpVD0Beh
         wVs/I85KKWUK2RNt1ytlEBXuBVBUMK4ixA77Zq9/C0HGU19+wKqeaMg2pmS4FB/zvMlU
         BhBhjN4+kUn7RiYoQmjPllmqpc0GdpXbsDvIvQOsiBTH8RTrm/b0kJnMfgqVufIycT8R
         0owqkZDIpfImymnp2vzF5dfBwWlQljBvPykcy/BPBNLYPeKAg92rh9eM0FzuvsVR8Bxg
         pNbQ==
X-Forwarded-Encrypted: i=1; AL+hErHuSXu5ZszVOJfiHH5JVoVDYHZM5E9jYP1ImUS2fBqDmyZxTX41CyCDiqr7UqcX1UgbG0Mf9mW2+TZVgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgdXwbidKovB2V7w0SedQpm9KD4eMguBsmc8Ik/M103vx7X9AK
	bWzpgyJiKAKv8dhtKLv/ibGToLieO3Hr3YsusfcjEjhrtrvgWzWPz8zN
X-Gm-Gg: AZFdTZclE5KvIkLxwHh4ntrlFyGqVDVSeVapckRbGTIivJfrhZfmU56hIUBU7GitMP4
	+J9acPaSQq31EmPjBjHZLZZGtzG/9DKA4MNzIZ9l5+pHvo4A9sCjAEA955Q3GyNZmnhIZPBhW2H
	h3LbkG62IxGIdGxYbN0iFzWZogxhhebfACF06RJYD/RpyCUqJXWaY+PZQZbejSm4Pfke0+62Zxj
	50qR/+bfzBRUwQw+jupUd/DKJilSDB9Yqse1lBRf2sx4+LmtlhoDi9tzJ9NfYFmDosj7qwyeK9h
	yuGRBRV3xo+yZ4BESUBH8QY9NxlXos84lKbSCnHvwWy4a6TrbZLRvAhwNQpjUEMRfpkDTa3NMP3
	Df7tIGcraNmrFyZjn/1olzyrJ+jWfj4yFbEKlnWQmBfzFfgkQVg0mzvn5nKUBgBaxMYGLq3Hh7u
	AUKv/3x6Ce6A3C+XeeW8aKgIwlU3dgMJ5MGKyHxi+xHjpnMlogkel1eAIJvTpvX5ImnLE4yY1lS
	fL0ukgIbK6hSIHGQFFwPZPqCPvlg+l+rVVlcuMm77rP5jGBFQTV2BAIL5TcsbBTBkS6B/s0N6uU
	zwYqXeLx8lMZvWos/fClp7Gf
X-Received: by 2002:a05:7300:7496:b0:389:a992:beeb with SMTP id 5a478bee46e88-389fc948884mr4467758eec.14.1797165922298;
        Sun, 13 Dec 2026 04:45:22 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm20753729eec.7.2026.12.13.04.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:45:21 -0800 (PST)
Date: Sun, 13 Dec 2026 20:45:03 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: tsubakui39@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 2/4] platform/x86: bitland-mifs-wmi: Skip echoed hwmon
 queries
Message-ID: <ax6R8bxG5QbKydrw@qby-laptop>
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-2-1b315d8dd4db@gmail.com>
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
In-Reply-To: <20261213-huaqin-hqwi-tm2127-v1-2-1b315d8dd4db@gmail.com>

On 26/12/13 07:30PM, tsubaki39 via B4 Relay wrote:
> From: tsubaki39 <tsubakui39@gmail.com>
> 
> The same firmware also echoes GET requests for WMI_FN_FAN_SPEEDS
> (0x0d00) and WMI_FN_CPU_THERMOMETER (0x1600), leaving all hwmon
> attributes returning -EIO.
> 
> Check both functions during probe with bitland_mifs_query_echoed(),
> only expose supported sensor types in laptop_hwmon_is_visible(), and
> skip registering the hwmon device when neither is supported. Guard
> hwmon_notify_event() when fan sensors are absent.
> 
> Signed-off-by: tsubaki39 <tsubakui39@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 46 +++++++++++++++++++++++++++------
>  1 file changed, 38 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index a7d79925741..4aa05b8b45b 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -306,6 +306,8 @@ struct bitland_mifs_wmi_data {
>  	const struct bitland_mifs_quirks *quirks;
>  	enum platform_profile_option saved_profile;
>  	bool profile_saved;
> +	bool has_fans;
> +	bool has_temp;
>  };
>  
>  static int bitland_mifs_wmi_invoke(struct bitland_mifs_wmi_data *data,
> @@ -630,6 +632,21 @@ static const char *const fan_labels[] = {
>  	"SYS", /* 2 */
>  };
>  
> +static umode_t laptop_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_types type,
> +				       u32 attr, int channel)
> +{
> +	const struct bitland_mifs_wmi_data *data = drvdata;
> +
> +	switch (type) {
> +	case hwmon_temp:
> +		return data->has_temp ? 0444 : 0;
> +	case hwmon_fan:
> +		return data->has_fans ? 0444 : 0;
> +	default:
> +		return 0;
> +	}
> +}
> +
>  static int laptop_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
>  			     u32 attr, int channel, long *val)
>  {
> @@ -693,7 +710,7 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
>  };
>  
>  static const struct hwmon_ops laptop_hwmon_ops = {
> -	.visible = 0444,
> +	.is_visible = laptop_hwmon_is_visible,
>  	.read = laptop_hwmon_read,
>  	.read_string = laptop_hwmon_read_string,
>  };
> @@ -703,6 +720,20 @@ static const struct hwmon_chip_info laptop_chip_info = {
>  	.info = laptop_hwmon_info,
>  };
>  
> +static int bitland_mifs_register_hwmon(struct bitland_mifs_wmi_data *data)
> +{
> +	struct device *dev = &data->wdev->dev;
> +
> +	data->has_fans = !bitland_mifs_query_echoed(data, WMI_FN_FAN_SPEEDS);
> +	data->has_temp = !bitland_mifs_query_echoed(data, WMI_FN_CPU_THERMOMETER);
> +	if (!data->has_fans && !data->has_temp)
> +		return 0;
> +
> +	data->hwmon_dev = devm_hwmon_device_register_with_info(dev, "bitland_mifs", data,
> +							       &laptop_chip_info, NULL);
> +	return PTR_ERR_OR_ZERO(data->hwmon_dev);
> +}
> +
>  static int laptop_kbd_led_set(struct led_classdev *led_cdev,
>  			      enum led_brightness value)
>  {
> @@ -965,6 +996,9 @@ static int bitland_notifier_callback(struct notifier_block *nb,
>  		platform_profile_cycle();
>  		return NOTIFY_OK;
>  	case BITLAND_NOTIFY_HWMON:
> +		if (!data_ctx->has_fans)
> +			return NOTIFY_DONE;
> +
>  		fan_info = data;
>  
>  		hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
> @@ -1057,13 +1091,9 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  		return ret;
>  
>  	/* Register hwmon */
> -	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
> -								   "bitland_mifs",
> -								   drv_data,
> -								   &laptop_chip_info,
> -								   NULL);
> -	if (IS_ERR(drv_data->hwmon_dev))
> -		return PTR_ERR(drv_data->hwmon_dev);
> +	ret = bitland_mifs_register_hwmon(drv_data);
> +	if (ret)
> +		return ret;
>  
>  	/* Register keyboard LED */
>  	drv_data->kbd_led.max_brightness = 3;
> 
> -- 
> 2.56.1
> 
> 
Hi,

The implementation looks clean and well-guarded. Once the Signed-off-by
identity issue for the series is addressed in v2, feel free to include:

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
