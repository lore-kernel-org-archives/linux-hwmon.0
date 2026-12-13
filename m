Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164048;
	b=zZqi6RfoVELPl+uRphJ50iJd3HITy/Imx9i7d/FKmU7Ryf0VFF/59CzUttl1MpfmWUdq
	 CapChRvhrVyMzBAYOaMLync+f0BhmRoHfHHWamCK/MufOu3eBJJjTvKGKUbKq74ejWlbM
	 wvwFCGaljthHxoj8BDffdZ+4vmIjBSj/JNXhMzmC8R9rVn1nkUN4iO0QXWSo+yS0yiu/S
	 0P6I37Vi9BugWWP5RkNZzgB37glgUd64Aja7lKO2JR0Rs8VdjJycKprHZ4Qe4U6wy9sbo
	 l7k4Hgmi4k6ovajyNKLV6sk0TkpwmNZdbb/73QcxRYjgtGk8Iv/xOwmpJPgcOxxLlpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PxaoK2/adpUB0fgOvDcH6PnQnIBKzA3F9hmg67aG7+Q=;
	b=CTDUCOOZRygsYuLGMlw+5eGxvXotOc3LAZyEHagnRDnIzAbHkCsFIcMcVck96TVkTFrd
	 pBenb2IAjWXzRnLV9tch59vP7rVhwGk+i36m8vT0Bo77cZ4pBeOhRbQ3hiWJzX2WXylQB
	 iaeURdnAFb1k1SQrtHAVQfOUAj+YuOrGzjUMNs5vb8a4KayI04eBziNVoiv1pY+ywTX3S
	 ctmPVYgrd0VHRxDX/KlreHPFt+d31A0R6L4f8bdBHyqTBVLmCwPt5myAYSL8vYflU0B8r
	 im/zzyVv78wO79JUjcDXNQ8ZEdzssW1UYW7wywk4itBH4UQK4MD12uLFpwOcaAngapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2RP8iHY;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36584606A32C
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 12:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36584606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2RP8iHY
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0414c1062so13396205ad.2
        for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 04:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164047; x=1797768847; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PxaoK2/adpUB0fgOvDcH6PnQnIBKzA3F9hmg67aG7+Q=;
        b=F2RP8iHY8Tnac/nZ/di10z0Yv0WD+JURyxOZe0ZJILQ90PPB85rzzgIScKuc+1EfQF
         Idpt9+9TjFOqPibpajfeCV2ukFEGeFBgNfwVJQPLixw+js1VLEOJA2ApQSInbKUY9Ziy
         Gcnyz2QZhN1UQnBYhVmGG4EsUaReym3IRc//4O7gUATg74UgU0ZmMQj3WI83PPbh3XtV
         RIXWjOGP0Pxa9b5MEo9rk1wUtaferTcHEUwIde4AG9etI/iQ5+ORo6/uoBxC7azj629Y
         lTixkFrTa3Ww6LRWQbUdgjIqrUY1ClsWLJ8cmBuaJyh3fGkRnUpCcWh34Rx4vZwN9Mzf
         Ki6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164047; x=1797768847;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PxaoK2/adpUB0fgOvDcH6PnQnIBKzA3F9hmg67aG7+Q=;
        b=xnCd+Wmoi+kQv7t3xwbC9MEDPKVkKwH7iK2wm6ldJX3PWOKEO/RgOgkzx9DvsFmSb1
         47/4ThWz7RfDONDus9VxjkbWPTkZC70u1IZFvJVX5dL2r4w/HhuaFki4MYVAS7bBqIZJ
         0TKCR42yZmtxhBztC/AataCeKDQMtIKqhxieaZ2I8GJRrL/6xyKSVMgGgp7JdwYMr2TP
         Q5FP8KHD8xIyB1p33IJA4iG8mUiP3ij4KhExGZnoXSxRpDEwSE9NE0fvkg4BLEAVO0ZE
         sTYqs8SE4Gl0TFAuKqsCyIhTie5KNERjkAbYdQNVW97BwwetK1dpLv4Mr4UtbAznJNPo
         HowQ==
X-Forwarded-Encrypted: i=1; AL+hErFyhG73AFqEK4Hph79vlY+61SyolzED0Yvy87+AEIGUnyM1vWmmseC8huZeul4PCSlx61BF/DWBCF/9SA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFekKDgLmQmQQhT2p5xOZicoKIzm2gUg6U78UBKo9CDGhZpuIF1
	U/Hej1sQ/hiwpOZd2F3GMhWTeMU2DT3MUYqkgjdG7KKHtFia/5oNSubZ
X-Gm-Gg: AZFdTZck9rUf6onuLJWQycs5dDrB45kjMVajo3UeqtMLEP1cwZyeH3jSDve4gfEBIKu
	wktuHCQI1wFSYwlFju2OujliRUMLsvO6ORarMK6T1b8nNui3Vr25d1Yk4NOiWnOHIO1pcK2YThA
	TPyQ9pipo8Zw547y2xMscVU1snvwms7YGsWiNTKEd0y9lJFRraZb1/Q2XXq9i7cIXzR7ebPmEBa
	MxCgGWUya9Msxj+W6mi981LtAq1yiA+6muCjMF5G+AkcFMcofHuHXdsYOZ6iIdteZ4u3uNQM0Vj
	rUDMvzheJsiXIsDWu2DRSuPFhMHIoE+Dl1eMSAJcyVey9omsEo+bfSdujmrgs3f6yT4YRxYQEma
	hcFNsjN7x/0k49OOW7J/GCo0kc8XhLlIkhHsK9mlqinyIj5ipUcgPpBTMzhTfIVoeCglw4cPKmV
	vCYpwA4rJqhpVGuLSf/PmapHl3Z0E3QgsHtleFxvcYwqRTRuCQN/hLoULWVcM5wiQgKGecBtqRZ
	4ms73+yxrnRNtzImR/cK99TCvEuEGsX/0p7IymV6Th20Mj63+1QOG7xa/UTz7K8C57zW7KcAzSL
	odeshPFlOz1qUjw6aKZt5m8=
X-Received: by 2002:a17:903:fae:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f49f54f931mr30834375ad.41.1797164047417;
        Sun, 13 Dec 2026 04:14:07 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b65fsm17552055ad.20.2026.12.13.04.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:14:06 -0800 (PST)
Date: Sun, 13 Dec 2026 20:14:02 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: tsubakui39@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform
 profile on echoed GET
Message-ID: <ax6LQPkMqt4zK7uH@qby-laptop>
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com>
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
In-Reply-To: <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com>

On 26/12/13 07:30PM, tsubaki39 via B4 Relay wrote:
> From: tsubaki39 <tsubakui39@gmail.com>
> 
> On some laptops exposing the Bitland MIFS control GUID, such as the
> TIMI A29R (TM2127), GET for WMI_FN_SYSTEM_PER_MODE (0x0800) is not
> implemented and WMAA returns the 32-byte request buffer untouched.
> Because bitland-mifs-wmi registers a platform_profile handler anyway,
> reading the profile returns -EIO and gets in the way of another driver
> providing platform profiles.
> 
> Factor out bitland_mifs_wmi_invoke() and check at probe time whether
> GET 0x0800 is echoed back verbatim. If so, skip registering the
> platform_profile device and AC notifier, and guard the profile
> notifier callbacks when pp_dev is NULL. Also return NOTIFY_DONE from
> bitland_notifier_callback() for events it does not handle.
> 
> Signed-off-by: tsubaki39 <tsubakui39@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 102 ++++++++++++++++++++++----------
>  1 file changed, 72 insertions(+), 30 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index e0f7911faad..a7d79925741 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -10,6 +10,7 @@
>  #include <linux/acpi.h>
>  #include <linux/array_size.h>
>  #include <linux/bits.h>
> +#include <linux/cleanup.h>
>  #include <linux/container_of.h>
>  #include <linux/dev_printk.h>
>  #include <linux/dmi.h>
> @@ -24,10 +25,12 @@
>  #include <linux/kernel.h>
>  #include <linux/leds.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/notifier.h>
>  #include <linux/platform_profile.h>
>  #include <linux/pm.h>
>  #include <linux/power_supply.h>
> +#include <linux/slab.h>
>  #include <linux/stddef.h>
>  #include <linux/string.h>
>  #include <linux/sysfs.h>
> @@ -305,21 +308,28 @@ struct bitland_mifs_wmi_data {
>  	bool profile_saved;
>  };
>  
> +static int bitland_mifs_wmi_invoke(struct bitland_mifs_wmi_data *data,
> +				   const struct bitland_mifs_input *input,
> +				   struct wmi_buffer *out)
> +{
> +	struct wmi_buffer in_buf = { .length = sizeof(*input), .data = (void *)input };
> +
> +	guard(mutex)(&data->lock);
> +	return wmidev_invoke_method(data->wdev, 0, 1, &in_buf, out,
> +				    sizeof(union bitland_mifs_output_buf));
> +}
> +
>  static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
>  				 const struct bitland_mifs_input *input,
>  				 struct bitland_mifs_output_head_rc *output)
>  {
> -	struct wmi_buffer in_buf = { .length = sizeof(*input), .data = (void *)input };
> -	struct wmi_buffer out_buf = { 0 };
> +	struct wmi_buffer out_buf;
>  	const u8 *payload_data;
>  	__le16 return_code;
>  	__le16 function;
>  	int ret;
>  
> -	guard(mutex)(&data->lock);
> -
> -	ret = wmidev_invoke_method(data->wdev, 0, 1, &in_buf, &out_buf,
> -				   sizeof(union bitland_mifs_output_buf));
> +	ret = bitland_mifs_wmi_invoke(data, input, &out_buf);
>  	if (ret)
>  		return ret;
>  
> @@ -361,6 +371,24 @@ static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
>  	return 0;
>  }
>  
> +/* Some firmware leaves the request buffer unchanged for unsupported queries. */
> +static bool bitland_mifs_query_echoed(struct bitland_mifs_wmi_data *data,
> +				      enum bitland_mifs_function function)
> +{
> +	struct bitland_mifs_input input = {
> +		.operation = cpu_to_le16(WMI_METHOD_GET),
> +		.function = cpu_to_le16(function),
> +	};
> +	struct wmi_buffer out;
> +
> +	if (bitland_mifs_wmi_invoke(data, &input, &out))
> +		return false;
> +
> +	void *reply __free(kfree) = out.data;
> +
> +	return out.length == sizeof(input) && !memcmp(reply, &input, sizeof(input));
> +}
> +
>  static int laptop_profile_get(struct device *dev,
>  			      enum platform_profile_option *profile)
>  {
> @@ -923,23 +951,51 @@ static int bitland_notifier_callback(struct notifier_block *nb,
>  		brightness = data;
>  		led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
>  							  *brightness);
> -		break;
> +		return NOTIFY_OK;
>  	case BITLAND_NOTIFY_PLATFORM_PROFILE:
> +		if (!data_ctx->pp_dev)
> +			return NOTIFY_DONE;
> +
>  		platform_profile_notify(data_ctx->pp_dev);
> -		break;
> +		return NOTIFY_OK;
>  	case BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE:
> -		if (data_ctx->pp_dev)
> -			platform_profile_cycle();
> -		break;
> +		if (!data_ctx->pp_dev)
> +			return NOTIFY_DONE;
> +
> +		platform_profile_cycle();
> +		return NOTIFY_OK;
>  	case BITLAND_NOTIFY_HWMON:
>  		fan_info = data;
>  
>  		hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
>  				   hwmon_fan_input, fan_info->channel);
> -		break;
> +		return NOTIFY_OK;
> +	default:
> +		return NOTIFY_DONE;
>  	}
> +}
> +
> +static int bitland_mifs_register_profile(struct bitland_mifs_wmi_data *data)
> +{
> +	struct device *dev = &data->wdev->dev;
> +	int ret;
> +
> +	if (bitland_mifs_query_echoed(data, WMI_FN_SYSTEM_PER_MODE))
> +		return 0;
> +
> +	data->pp_dev = devm_platform_profile_register(dev, DRV_NAME, data, &laptop_profile_ops);
> +	if (IS_ERR(data->pp_dev))
> +		return PTR_ERR(data->pp_dev);
> +
> +	if (!bitland_has_battery_entries(data->quirks))
> +		return 0;
>  
> -	return NOTIFY_OK;
> +	data->ac_notifier.notifier_call = bitland_ac_notify;
> +	ret = register_acpi_notifier(&data->ac_notifier);
> +	if (ret)
> +		return ret;
> +
> +	return devm_add_action_or_reset(dev, bitland_ac_notifier_unregister, &data->ac_notifier);
>  }
>  
>  static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
> @@ -996,23 +1052,9 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  	}
>  
>  	/* Register platform profile */
> -	drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME, drv_data,
> -							  &laptop_profile_ops);
> -	if (IS_ERR(drv_data->pp_dev))
> -		return PTR_ERR(drv_data->pp_dev);
> -
> -	if (bitland_has_battery_entries(drv_data->quirks)) {
> -		drv_data->ac_notifier.notifier_call = bitland_ac_notify;
> -		ret = register_acpi_notifier(&drv_data->ac_notifier);
> -		if (ret)
> -			return ret;
> -
> -		ret = devm_add_action_or_reset(&wdev->dev,
> -					       bitland_ac_notifier_unregister,
> -					       &drv_data->ac_notifier);
> -		if (ret)
> -			return ret;
> -	}
> +	ret = bitland_mifs_register_profile(drv_data);
> +	if (ret)
> +		return ret;
>  
>  	/* Register hwmon */
>  	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
> 
> -- 
> 2.56.1
> 
> 
Hi, the code looks good overall.
Just one problem: Please use your known identity for your contribution
https://docs.kernel.org/process/submitting-patches.html#sign-your-work-the-developer-s-certificate-of-origin

With that updated in v2, feel free to include the tag:

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
