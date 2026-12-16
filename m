Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393623;
	b=t6awLPxoYgc7hn7cNx+twwXzgMM3OZB9wa4iNJDcsOgYioZtMVTqiVkCmc8pslGECidn
	 OUcUOxyeWo1cY95O7b0tUwBOC6/N7Fw1SpU+kQ6axJVFYZeJFNYYCmgxbfjcWzyOEVMSL
	 Tq7EuoXPIzDVAYvTijv7SyHwlaLXHoKN+qG8UVMS7PrnpYPiPvAjP3FAETt0N3iLvQZhv
	 YJ0FSP7oYC/XzqFE2dH84Wzi2UHPGxXpC9R8HG6Toow5M2j3G+NDAJKGzec7Nl97NPW/V
	 B5rgK674Ysb8KV2hc+iutzfkUja5Sua3ywrtlpcpevsgwDwA3IlNdgP7ATdRpavbqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aTJrPwuhx1jzAokzpYUDScxOJB1yFo6CLCYBBAzlS6w=;
	b=UGtKf/iKhjhqq/z3wf7ApzpK91bYe0dW0CUVkzqp/gMqJWA7r3orCW86UZclYLRcv5cv
	 bfjEQ7BrTk+ppHO+nZTo9zE746arZaB7qseDeU1BRkbP8r6pF1PYpophhgHu/0vTp7yst
	 2hsKIIZC4lGFa2zUmJbH5HW/KLZ5qb61oxpO1ezE6zl8ZctC1Vx1NwU9AqF9sDOCTqMSp
	 /lpQGOPUXfhv0dpFNNeBPuLlbE/CDIZm8gOLJC5HTUhKXpDZmdCjZs57558zaf4mtIkE4
	 vpVLkATiJERnH4/80lKtMGUEi3uKQ4d1554yqJD5FVf/KzMKNg+r8vArJmIK3tnqsoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaEScoYe;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190A6606A684
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 04:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 190A6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaEScoYe
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-170135e43c7so2078060c88.0
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 20:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393622; x=1797998422; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aTJrPwuhx1jzAokzpYUDScxOJB1yFo6CLCYBBAzlS6w=;
        b=kaEScoYeYx+KTRom9942NsFp52b1r31nPmftHkAon8J4yH0lcbt6xhMQpKsocrUs+5
         WTOCbGRpM1H86iTkVP7txzdxrZYiifZiALJR4akkRMT01bZyxZ0r+BZaXKByENsfG4sz
         lILLW++kMo+rA8/y4AqTNIxnhSixzC+wylobsqYwg/IKdGNt29XSly0+mQABr9tuHAlc
         MmXQWCiH3vqlvNW1NnxAbRWX/j5eOTTuT5fLiasaif8+E83uWEsmbPxa3vzX1vS5lhdx
         xxnqJxqiSQfjJ9m5SVhr7tg8V/I0Z8xovSxRczjtAEWrUbPln2QtkImW2l3mTU6nyPQZ
         EI3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393622; x=1797998422;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aTJrPwuhx1jzAokzpYUDScxOJB1yFo6CLCYBBAzlS6w=;
        b=1ShhLJ4MNFZDZsNJXxwjUoKPB39RxQV0ogO4CFxiA0F4NRz3QO/I9iPpY5DqU3FtGl
         7PCEF0oo7578Fs5DHic3KMG8vFY/MG7ehZGoGb8rxYgJXC1ueuOzzPJThswz4ifpEKh4
         ZzsAEe/AOHdYNMSg/GkEv5EOQ2hXAOZgCNd8ixPJwl12nHu8UJfhHOOiz9pbJBE09+lW
         TR4b1aoyN5O8eK7ae3MuUG/Iudfs0ispbT+F52i6wIimaJyWVn3bNKa9W+GtXDAKZKOu
         0XNLJLrCujqEGjUL6Vu80pv/RgLZr7vy6G3eDZyJlv3HuY2Xbc9pbAvfpXOaz979YNEN
         W10w==
X-Forwarded-Encrypted: i=1; AL+hErHpcvGhX+qOzOM5JtV2QE/ob8XqD5UvsmStIpXtb71GG7PcoBOn1sMuZmQutHmkUZ+1TGDd18/gDDt62g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvjt4wGquk1P1humdUzcc6LbcnzBV4WYb1ojyVXmXs6QKE4fP0
	zMqhit6ZLD55cBuSj3tqF+fJyZXwX//zjJweDyY4KaefZSFmc0zj9crI
X-Gm-Gg: AZFdTZdg65TtK3kf9H0IbhMvlBKTj5CQEoaGVVdtfB0zs/Zft/5O/EfPARI5iLfPV5x
	GiZqqOK2FzREQYymiUiDIBZCoD/mm26GwLfxhaIngNyP/oKliF6vaUwtOufDCvyt26e0cjA2i9O
	bjYVudCHCJgHIbk5X60t+buvqWeZNnUvUjjBWTdh/5gStYuCMJpVcZuvpBPCHeHr5eN6omgeRf1
	bGFWup7icbW666BsxNvuF5Cxka2lrIzkC+Wi8ytwnSTromTc88+dCc9zjZoDXt5QeHaHcnpGpS8
	LszVJ9QRqxSPiFbsiVkCFeXUoKUKa9Ez0HFbvxRewrD253WI0Rd+ISKUY+wNyAYplvIAYrfLln7
	sS96Sqg55L90DktHH54ivaoZ0pUPZzcIxhOaIOJyNz142QzNAnAvQSVB1h5td181stWjT8XpsFl
	ktVy6lhGa59kt+7k7PtjvSo4QeNSRQXbS65ywJfdogMwL0WFjbWQkMD3kbw+O3ruYZ518ItzUL1
	COcvvArWUXu/Uinql+WXwjsFolg11xeNDSc4uLUWwDNPDxMhmm5hLNB6bA5Hg7W+6j1XQGDPKtK
	s8+Fw5K2WE8jchkrR5mISRUyo7jM+WBTA9KrsqdgMqx2dbSZeyDp6KtrxMNbA2c=
X-Received: by 2002:a05:701a:698f:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b8ed24bf85mr869331c88.19.1797393621950;
        Tue, 15 Dec 2026 20:00:21 -0800 (PST)
Received: from localhost ([20.89.137.63])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm8067245c88.6.2026.12.15.20.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:00:21 -0800 (PST)
Date: Wed, 16 Dec 2026 12:00:18 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: tsubakui39@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 3/4] platform/x86: bitland-mifs-wmi: Export notifier
 registration
Message-ID: <ayIMeb5lQh1i54z_@qby-laptop>
References: <20261215-huaqin-hqwi-tm2127-v3-0-f24c0525c877@gmail.com>
 <20261215-huaqin-hqwi-tm2127-v3-3-f24c0525c877@gmail.com>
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
In-Reply-To: <20261215-huaqin-hqwi-tm2127-v3-3-f24c0525c877@gmail.com>

On 26/12/15 10:37AM, Miqi Zhang via B4 Relay wrote:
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
>  drivers/platform/x86/bitland-mifs-wmi.h | 33 +++++++++++++++++++++++++++++++++
>  3 files changed, 52 insertions(+), 16 deletions(-)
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
> index f032aeb775b..595c1279f9b 100644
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
> @@ -972,6 +963,20 @@ static const struct key_entry bitland_mifs_wmi_keymap[] = {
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
> @@ -1111,9 +1116,7 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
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
> index 00000000000..f19e4085e44
> --- /dev/null
> +++ b/drivers/platform/x86/bitland-mifs-wmi.h
> @@ -0,0 +1,33 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef _BITLAND_MIFS_WMI_H_
> +#define _BITLAND_MIFS_WMI_H_
> +
> +#include <linux/kconfig.h>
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
> +#if IS_REACHABLE(CONFIG_BITLAND_MIFS_WMI)
> +int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb);
> +#else
> +static inline int devm_bitland_mifs_register_notifier(struct device *dev,
> +						      struct notifier_block *nb)
> +{
> +	return 0;
> +}
> +#endif
> +
> +#endif

Looks great!

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
