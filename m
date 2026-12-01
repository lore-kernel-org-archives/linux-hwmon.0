Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154694;
	b=UdgJhVeoe0xz3jBV6CCwSg1TO1QKFvXiZLfHhEihcs/EL+4VsjfKy1qc3BJgQR0UV71d
	 xjBNS5VBbM78IxMvGCDZpJZr/q5Nl+7nQTw/17e3Jbcut7x41e8a1SInzYBINRBJpiYwB
	 X5IgBbwXBzXaxp8zKsScAuzV1pyMx/s2vnPHl8GaYatEbqrQAHp+1kYifAg5m6RsSNUo+
	 5sWNtK9QVzAm1Te03Wa4Z+EFmrg8YCACnFbrToTFDR74FP7cyszToNsOBvnA3c0wdd2KL
	 9gg23H/xo+zLNJhOXrS+3UPN+SQZfwSd8vQ44UkMwXEIhQtNo2AenoKOK2Hxo7QgWuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fMR9hIyq9PljcQpkP452kstEemZyqVKbJgCnXKvj5D4=;
	b=z6LyodSP4SZ7FTb9yev9I37oOfDgZknlk5UwXqHC96W/AJM638wOl+vZCuXothfhLmjy
	 Q/cvGebujQJDQ8w4jrFuW9TFvcNO7k8Ekg/wmL3V8p2WiSLqK+k6GBeAp3G/niJ5rhcD2
	 kTq2AB8wtjotxtII3ObQGxDvHFSPsK7SJbVmaG89svupLHZcCs8YuLFGZ1SxUZWvfSx2w
	 QD2BQTrBbsxGJ0/mIrM8k2CuCPf87EvpE9eX6mn8vePaHWYghpm0mlNcUOFzfJMgRscyT
	 3re1xv1LScvi8NFY2L8a0TmYd/ovXceyBN9+X5zupxR/7nihOLSTMWZlUQXJqBOZ/NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fCtn9A2z;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F20606A327
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 19:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F20606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fCtn9A2z
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-85ac281604dso6292862a34.0
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 11:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796154692; x=1796759492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fMR9hIyq9PljcQpkP452kstEemZyqVKbJgCnXKvj5D4=;
        b=fCtn9A2zg/gW64i0DbF6TKVTuJhbiFGGNq/0KcB9UejY7way7ISJGvu9n3a3aNalfh
         uAUdQch3nwTMvlnx5T36kQ/Stiaxm8cC3GZdRhVF/YqJeEI83DUf/MEV/52M3IGRRgok
         6JyHKteUgm/haG/kK2f6Q1x34yccKgB9HrRDM51JpSkz5JsFwa25ErkkA8vIgUI5Ct75
         PDYY7MY6RdpX2QhhrtFesPixtlKn8Yn7RC0tDhI7assmDmkHFfXb7wIz++sFVeO54N/r
         0X3pYg+3lzdjUVn0Y6K9fopCREs7Exqb9JGqXpNzD9b0VqgBYXCDp30VfcdF6TF1E7GO
         2Gqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154692; x=1796759492;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fMR9hIyq9PljcQpkP452kstEemZyqVKbJgCnXKvj5D4=;
        b=TghmNRmHe8lI046YKR/hBlTo8wofxoL4piGZNtC+xwodCbahVTMocm8uZp7mUmpvip
         iHkBuy7dbaLrB8P9KYjZfnJzpOmq3jyZdrYx3sR9UsgGU/iLroWuQEuFGbmfPEXKxB3r
         K4cu9TTGViyxASlm+zOtnAvfV4iV0+dGJPqVW30aAxjhVIuBjwBkMxAY3OEMP/vu8pMC
         q6q4LrvaWkdXj93t9fbF0Io0TkueIfW2K6Du26SWsgNWiUZCSvzu41dl+VoyCNjT+S5Q
         ydKLbVbxPO8ldc0bSxYFx1d13XtkNbcMHqSqQPtResO81+PZ7C6cxKygNHQTN0hg2xt+
         rf3Q==
X-Gm-Message-State: APuU4Z9YwtBS0bT0aC9c/Hs+k2Zzk3t1mZgWm7U0S0p5sqJ49S7ez683
	eeXxW5/U/BGYN2c9wriPbXmgOqTYSWY7iTjqjQwydvDc0EQCodj1qiKW7oZMRvpX0j8=
X-Gm-Gg: AZFdTZcJp2KvJgRujg6cJrcCaKQ4G3RDeRBbrZH7TrigshaYtRpYGmXGDM9KtFFuyPI
	6rFf0KbJPt3Ipunz4C7vLOSoR6DXu0i6AEDJlHjAEvSfB5NtrG26tQMfryZu0/y8kdY6654QKZM
	exHSWESjq8NvxF8FMJaL5vOsSlChXJ6uMAFDh1sbKDnKvuRj1qa6oFIZwv73WrNVv6xDg/p3D2n
	fsV9jzEvsvmycOWAa+fovykwWXossXgZATANhr2f4h/ecUfdFUdh2CF/IbJMmDDamd3V0yPm9PW
	gSDVpBrW2BieZ96jb9AuV47cW8q0tMugTwjGAHOO2tKxZltHrL0Sx9wxz3XHv4m0HJcA3pZdPBY
	i1Njh8AW4zIcSTEoutZ3O69QEETObUjJDbGkmxYwlRZoHD4qtbR9YCEQomWY2p26fA2mFU1GS5K
	O85XU9FBiVQDLScJHNrGtzo3+AYSC+n1wBfCG8HfXKWSvjVX226evGFFG2KaEuM7pwzudLRbhS3
	jltGvBzBNAOIRb5XMVOgtbCQrRxjCtQq3vvm2J2ojkz7NDoEkeo/XR9V1l4bcQh1plRnRCOQAHo
	8kuBnAcIRXrhucoWZqMGpxAMI32wQqV0/Tx+M9ulxsMz+AdObbpYpcyPudqwr0FNTaYXKI0kB3w
	=
X-Received: by 2002:a05:6830:442a:b0:862:a48e:24c7 with SMTP id 46e09a7af769-86315a868a5mr40875173a34.30.1796154692597;
        Tue, 01 Dec 2026 11:51:32 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:7f4f:87d:32a2:1768? ([2600:8803:e7e4:500:7f4f:87d:32a2:1768])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f6d33sm26516933a34.18.2026.12.01.11.51.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 11:51:32 -0800 (PST)
Message-ID: <e76ef77c-a6bc-43b1-9be5-b6b30b77ae80@baylibre.com>
Date: Tue, 1 Dec 2026 13:51:31 -0600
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
Subject: Re: [PATCH] hwmon: (da9052) Tie the tsiref regulator to the hwmon
 device
To: arina.kharlamova@mbzuai.ac.ae,
 Support Opensource <support.opensource@diasemi.com>,
 Guenter Roeck <linux@roeck-us.net>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Jonathan Cameron <jic23@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261201-s2p-lpr-hwmon-v1-1-c9dacf93eae1@mbzuai.ac.ae>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261201-s2p-lpr-hwmon-v1-1-c9dacf93eae1@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 1:26 PM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> da9052_hwmon_probe() calls devm_regulator_get_enable_read_voltage() on
> the parent MFD device, because the tsiref supply is described in the
> PMIC node. The reference and the enable then belong to the parent and
> are not dropped when the probe fails later or when the hwmon driver is
> unbound. Every new bind enables the regulator once more.
> 
> Look the regulator up on the parent, but enable it with the plain
> calls and disable and put it from a devm action of the hwmon device.
> 
> Fixes: d72fd5228c9f ("hwmon: (da9052) Use devm_regulator_get_enable_read_voltage()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> The tsiref regulator stays enabled after unbind or a failed probe,
> and every bind enables it once more.
> 
> I found this with spec2patch. I model-checked the probe and remove paths
> of the driver with CBMC against formal specifications of the kernel APIs
> it calls. The specifications are checked against the kernel source, and
> some of them are proved in Rocq against a transcription of the kernel
> code. I also checked lock usage separately. With the help of an AI
> coding assistant (Claude); I reviewed the analysis and the fix.
> Compile-tested only, not tested on hardware.
> ---
>  drivers/hwmon/da9052-hwmon.c | 37 +++++++++++++++++++++++++++++++++++--
>  1 file changed, 35 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/hwmon/da9052-hwmon.c b/drivers/hwmon/da9052-hwmon.c
> index a795b71c54f6..428da8022695 100644
> --- a/drivers/hwmon/da9052-hwmon.c
> +++ b/drivers/hwmon/da9052-hwmon.c
> @@ -391,6 +391,40 @@ static irqreturn_t da9052_tsi_datardy_irq(int irq, void *data)
>  	return IRQ_HANDLED;
>  }
>  
> +static void da9052_tsiref_disable(void *data)
> +{
> +	struct regulator *tsiref = data;
> +
> +	regulator_disable(tsiref);
> +	regulator_put(tsiref);
> +}
> +
> +/*
> + * The tsiref supply is a property of the parent node, so look it up there,
> + * but let this device own the reference and the enable.
> + */
> +static int da9052_tsiref_enable_read_voltage(struct device *dev)
> +{
> +	struct regulator *tsiref;
> +	int ret;
> +

Could use a comment similar to the one from devm_regulator_get_enable_read_voltage()
to explain why we use optional here (to get -ENODEV here instead of -EINVAL later).
It is not actually optional.

> +	tsiref = regulator_get_optional(dev->parent, "tsiref");
> +	if (IS_ERR(tsiref))
> +		return PTR_ERR(tsiref);
> +
> +	ret = regulator_enable(tsiref);
> +	if (ret) {
> +		regulator_put(tsiref);
> +		return ret;
> +	}
> +
> +	ret = devm_add_action_or_reset(dev, da9052_tsiref_disable, tsiref);
> +	if (ret)
> +		return ret;
> +
> +	return regulator_get_voltage(tsiref);
> +}
> +
>  static int da9052_hwmon_probe(struct platform_device *pdev)
>  {
>  	struct device *dev = &pdev->dev;
> @@ -413,8 +447,7 @@ static int da9052_hwmon_probe(struct platform_device *pdev)
>  		device_property_read_bool(pdev->dev.parent, "dlg,tsi-as-adc");
>  
>  	if (hwmon->tsi_as_adc) {
> -		tsiref_uv = devm_regulator_get_enable_read_voltage(dev->parent,
> -								   "tsiref");
> +		tsiref_uv = da9052_tsiref_enable_read_voltage(dev);

Why not da9052_tsiref_get_enable_read_voltage()?

>  		if (tsiref_uv < 0)
>  			return dev_err_probe(dev, tsiref_uv,
>  					     "failed to get tsiref voltage\n");
> 
> ---
> base-commit: 32a9f95f4fd42a0b7c0b750597e68175948fd3d0
> change-id: 20261201-s2p-lpr-hwmon-fb3f04daaa75
> 
> Best regards,
> --  
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

I made a few suggestions for improvement, but the important parts look
correct so...

Reviewed-by: David Lechner <dlechner@baylibre.com>


