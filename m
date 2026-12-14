Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219399;
	b=A3q0iRAbX02eYQ09N2TOMQkxm53VM2TI2KCQdc60RpR/akg3741lb4UXfUz6FxqJLCYr
	 JWTgpCSviZtY4H7D9CgI7lLKHAe7Y92q2AUXi1lckYv8I57lgr5tQtSIbK8g9vF5eWxxj
	 bLqomu7MDOxp7dvQtMbCWkh6F7vC64E1CRjk2QiT94C2OllhvJxK5fXAlbgHwkRrWvcg5
	 jLoFSy63/QzM/DyEQaDv6+iGxW3k1KByOPSiZA2KPgebgZrg0N3JIVxNj/BPBJEVk0ahE
	 u0eD7if81MV0WRzWpiD3uk1hffNXp1VyMA48AAK3mBx8RRImnAAh34VhmIxIxsJGI0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0fs3sZ82wLh2MnA7lwgGZL3dkNewa2mk0X+AamPJZX4=;
	b=zz2J1IzNY9OpKlZbn1+lIcY/rGQ1qL/ZKdNDmpDtKbXNfcVpGAK1dKFCTDrehr9bdt9D
	 OS0lnyeKMqzT3RIRGeVOH5e2v8LjhywX4qNnuuOeKVUdyi/AJp1MrUImLVz2eApRBgGr+
	 yY5/xa0cNeFvmwWoPRP7vlBIIVfzw1OquXQr2d4bReg/JOuC114D2WQR9ytRUsRJLewE5
	 cpDLX+a5PkOuOIgcJ33+we9wtax6+j7tuAxFgbqAPYpJF2cwcCIqhudtT9qnM/azbiSSB
	 yslYNQI+f9s7FdvsMy3mLASG1WdPGaG49H/h2+FDU/Kgs1Pih8YOsScAQ7CzHkYDFuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl2kbs5Z;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B46606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 03:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl2kbs5Z
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-170135e43c7so5020954c88.0
        for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 19:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219398; x=1797824198; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0fs3sZ82wLh2MnA7lwgGZL3dkNewa2mk0X+AamPJZX4=;
        b=vl2kbs5ZPoDVdo7tuagLcuG/wtObxJTuEK/pdF8m0wEzTdRlyFeT2M1yfGgu7GRm2K
         ck9NmJ2u/wCjOCGHZUqtGqErBm6GM2Hsr4TNUH1JHd53dtmq+TwQaujDh5ygvnFbEvnK
         dNqOT76eH2KISJUet7HSlx5UDAmiW41hQE1Hk+2YDEwG6zQneOnkEF1kLPn4tu7yFQ0o
         /+OBdfRmEZzfFcreMD8IKj9vtwjr2P9lUAYVeZjcIwoJ3E7uq0+bafoya65f1osKfsp6
         yiXDFFak7z5R5ZCOJXU5txiimnRfcOLRIII2/u+Kl5xGt27XRb0erCC/PvgbEvSsykts
         XuHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219398; x=1797824198;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fs3sZ82wLh2MnA7lwgGZL3dkNewa2mk0X+AamPJZX4=;
        b=EGPq9F5VMCqKWr+R3LQ3bLBu6jKWfbDfkU7fJRYUTOMnVa/VFdLLZexFLUz7MutFjT
         YUgjuLtwMfL+FBH2XA44jMwlb7W7D62JSUsV/xzCXZukU6s2QQ23yclNTa7LQqZdZYQI
         a9Ely7i7AyMbTzWfxGJgxA3AnsCRls9AJYOZJ7m3xgkRB+omT20p16ELVOpW8cgvCzlF
         V+It56piRdmXhAz2zlOhnGodgEmo8+RcEe5cJOgKFQL1oh3tqvdLbRaNve7R9n51UHK5
         yJPJhQEatSwwVW4zH4MAPwkdeuIMQGFm9xgkt61u60veW+1XVjj8H9F8x5AIGCdAq8c5
         YJMw==
X-Forwarded-Encrypted: i=1; AL+hErE1FjT474TQ5bTmCaV66W/7KbEiFWDfLFGHfznrFD2pevVoMngVcyOkUm7h6vER25QiJ4z2m2OnhrgIrw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+QsXv8Vjt/Qm4tN1fAdsvQYkr1ykio/mx3QzU+S0kPmtQ5uMxm
	A5GZxlr6LQWWnOUE2Ka3XMFjqh1UVguOfXLpqcn2M/UjgprzvFr+PQEl
X-Gm-Gg: AZFdTZcCO+FtTG0czr2qWygKjKOgpPp6tOfbzZzKP1kFlSNzS8U8omUQKDTcGSHjfZd
	YRHwJM4m6fNBfXFkuQT691K+DU/BeIbaYjZa0MswvtT/q9/uzlxxENz7A7sLXqUHwWJ36gd9Hce
	QdcUBJOii+AW1UqFwAnT3k1RGszPRCUKq8d8BTgFYN2qebPJMo56YRkKg4a4CKGT5hFG8UJV9fC
	lH4dGWX/C1Mg+Tsu3Bo1NER6+6tv7m3OMWVbLw9lfOQWYTWtCdmeNsgAwfO0wWM4cvpk43Sl3Xw
	TFrUyw/Yuah7uHAAesUQG/t8PFLkso+zUhTMInAR60V96muvemJMBAK3ufg8Ja0PaKLq+1JPfg2
	Uoesgyyr07zS5C5g4AoZZA+07J8wgQOFPw7wxPwj/Zb3kac5pC4WM8bGQMA6udwm9RFxtHAJO28
	l5GzO6Nzs/Biv1R0/gZayTbiAYryUND49+Xwknpbit33rwenA9eeGHFJUpH6lr6s7o6k8m530bl
	7Bp6YgcnY+xSeIpfrlbCMKQS62k3C4TYj4Sbw3diMglDJr3IfQYUM2VW8kRobX4rZiabS5MAUAP
	+2/bMbEO3OZ4PaRTwoKoB04=
X-Received: by 2002:a05:7300:72cf:b0:387:533f:71d7 with SMTP id 5a478bee46e88-389fc953580mr6486467eec.29.1797219398193;
        Sun, 13 Dec 2026 19:36:38 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dc8e5sm22250430eec.21.2026.12.13.19.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:36:37 -0800 (PST)
Date: Mon, 14 Dec 2026 11:36:33 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: tsubakui39@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v2 3/4] platform/x86: bitland-mifs-wmi: Export notifier
 registration
Message-ID: <ax9hyuteZftNCEZs@qby-laptop>
References: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com>
 <20261214-huaqin-hqwi-tm2127-v2-3-54b6dd89a830@gmail.com>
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
In-Reply-To: <20261214-huaqin-hqwi-tm2127-v2-3-54b6dd89a830@gmail.com>

On 26/12/14 01:31AM, Miqi Zhang via B4 Relay wrote:
> From: Miqi Zhang <tsubakui39@gmail.com>
> 
> The MIFS WMI event GUID (46C93E13-EE9B-4262-8488-563BCA757FEF) is also
> used on laptops that control platform profiles through a separate WMI
> interface. bitland-mifs-wmi already handles the event device
> independently of the control interface.
> 
> Move the notifier action types into bitland-mifs-wmi.h and export
> devm_bitland_mifs_register_notifier() under the BITLAND_MIFS_WMI
> namespace so other drivers can subscribe to events directly.
> 
> Signed-off-by: Miqi Zhang <tsubakui39@gmail.com>
> ---
>  MAINTAINERS                             |  2 +-
>  drivers/platform/x86/bitland-mifs-wmi.c | 33 ++++++++++++++++++---------------
>  drivers/platform/x86/bitland-mifs-wmi.h | 24 ++++++++++++++++++++++++
>  3 files changed, 43 insertions(+), 16 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ba7650cb86b..87a84141d7f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23697,7 +23697,7 @@ M:	Mingyou Chen <qby140326@gmail.com>
>  M:	Ilya Gladyshev <ilya.gladyshev@linux.dev>
>  L:	platform-driver-x86@vger.kernel.org
>  S:	Maintained
> -F:	drivers/platform/x86/bitland-mifs-wmi.c
> +F:	drivers/platform/x86/bitland-mifs-wmi.[ch]
>  
>  REDPINE WIRELESS DRIVER
>  L:	linux-wireless@vger.kernel.org
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index 4aa05b8b45b..f42a3b37f57 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -17,6 +17,7 @@
>  #include <linux/device.h>
>  #include <linux/device/devres.h>
>  #include <linux/err.h>
> +#include <linux/export.h>
>  #include <linux/hwmon.h>
>  #include <linux/init.h>
>  #include <linux/input-event-codes.h>
> @@ -39,6 +40,8 @@
>  #include <linux/units.h>
>  #include <linux/wmi.h>
>  
> +#include "bitland-mifs-wmi.h"
> +
>  #define BI_HOTKEY_CODE(id, low, high) \
>  	(((u32)(high) << 24) | ((u32)(low) << 16) | ((u32)(id) << 8) | WMI_EVENT_TYPE_HOTKEY)
>  
> @@ -281,18 +284,6 @@ struct bitland_mifs_event {
>  
>  static BLOCKING_NOTIFIER_HEAD(bitland_notifier_list);
>  
> -enum bitland_notifier_actions {
> -	BITLAND_NOTIFY_KBD_BRIGHTNESS,
> -	BITLAND_NOTIFY_PLATFORM_PROFILE,
> -	BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE,
> -	BITLAND_NOTIFY_HWMON,
> -};
> -
> -struct bitland_fan_notify_data {
> -	int channel; /* 0 = CPU, 1 = GPU */
> -	u16 speed;
> -};
> -
>  struct bitland_mifs_wmi_data {
>  	struct wmi_device *wdev;
>  	struct mutex lock;		/* Protects WMI calls */
> @@ -969,6 +960,20 @@ static const struct key_entry bitland_mifs_wmi_keymap[] = {
>  	{ KE_END }
>  };
>  
> +/**
> + * devm_bitland_mifs_register_notifier() - Subscribe to Bitland MIFS events
> + * @dev: Device for resource management
> + * @nb: Notifier block for the events
> + *
> + * Context: Process context. May sleep.
> + * Return: %0 on success or a negative error code on failure.
> + */
> +int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb)
> +{
> +	return devm_blocking_notifier_chain_register(dev, &bitland_notifier_list, nb);
> +}
> +EXPORT_SYMBOL_NS_GPL(devm_bitland_mifs_register_notifier, "BITLAND_MIFS_WMI");
> +
>  static int bitland_notifier_callback(struct notifier_block *nb,
>  				     unsigned long action, void *data)
>  {
> @@ -1108,9 +1113,7 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  		return ret;
>  
>  	drv_data->notifier.notifier_call = bitland_notifier_callback;
> -	return devm_blocking_notifier_chain_register(&wdev->dev,
> -						     &bitland_notifier_list,
> -						     &drv_data->notifier);
> +	return devm_bitland_mifs_register_notifier(&wdev->dev, &drv_data->notifier);
>  }
>  
>  static bool bitland_is_ai_key_scancode(unsigned int code)
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.h b/drivers/platform/x86/bitland-mifs-wmi.h
> new file mode 100644
> index 00000000000..5220d1c3fce
> --- /dev/null
> +++ b/drivers/platform/x86/bitland-mifs-wmi.h
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef _BITLAND_MIFS_WMI_H_
> +#define _BITLAND_MIFS_WMI_H_
> +
> +#include <linux/types.h>
> +
> +struct device;
> +struct notifier_block;
> +
> +enum bitland_notifier_actions {
> +	BITLAND_NOTIFY_KBD_BRIGHTNESS,
> +	BITLAND_NOTIFY_PLATFORM_PROFILE,
> +	BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE,
> +	BITLAND_NOTIFY_HWMON,
> +};
> +
> +struct bitland_fan_notify_data {
> +	int channel; /* 0 = CPU, 1 = GPU */
> +	u16 speed;
> +};
> +
> +int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb);
How about add a stub implementation to avoid the undefined reference
error?


#if IS_REACHABLE(CONFIG_BITLAND_MIFS_WMI)
int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb);
#else
static inline int devm_bitland_mifs_register_notifier(struct device *dev,
						      struct notifier_block *nb)
{
	return 0;
}
#endif
> +
> +#endif
> 
> -- 
> 2.56.1
> 
> 
