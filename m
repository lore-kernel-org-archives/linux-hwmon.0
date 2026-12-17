Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480056;
	b=V1pExWo9p5AeizCDopkZJHxr7yvXTS1sXDkymtwjuRbArvUVRwNK4H23S2t7GaRnvv2N
	 SOZodyP14YXk3s9BbUO+uVJrUwrRx1amS3xFAXcTkjtHiFJQZnf9VhHJamX9B/T+fBXN9
	 yZr1sZ5k8MWIqoiejqhskPXW7d9Ebzks8MfXYgYwPEe8ceR0phuM3eZcwmM/AjgXibCdx
	 kiJ2cUGCou0iWu4T1zMsPOIVu15ot0dYzfTj60uqY6JMxAhBXmsHBRU0YJk1eHiHNwjtc
	 71vMPrK7paLTks4h7Tt34bZsIMk5SZKfY/WTlHSEN6uYkK98Klthi0POWZsQSVkTzXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480056;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=3TqeXignvkjqxIi5C/q8IglybIRbZc6y3c/HOC2skds=;
	b=O5G19IyX/BlPqBjEMQm/OSAbfRuSUNSwZ+P2FKvpKA54V7HAEdlYtT1ZXZQ1SO1rcG63
	 E1kcHqOklXgDw151hgVMnRsznl1h+aTwmqFhIiEO7tsJ+slvPIelA9Z0VDYISnM5ywoYh
	 GPRS0+uIPzDINAVVqPFc3GHtJtflHcqi/U1xZ0yMuaksLf0EtxK+/Fl9fVHtQRBAb2OMq
	 gDls750RWgc0xnHgXLSeIkgX7ZbyFsxsaPgP8mUFtsdEdcy41Srjwu0FPlgGClbQvajjP
	 Fsfp1ImeZrBs6wFOXgOUsDgxHMrdCfzxZgnB0XlPfdCpY/b4k8kBcgZIUdXVjVmUQ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ssHZzvRj;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F591606A322
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 04:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F591606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ssHZzvRj
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id e1yix12rUV16Ie2fnx2q5S; Thu, 17 Dec 2026 04:00:55 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id e2fmxxghukya2e2fnxM88N; Thu, 17 Dec 2026 04:00:55 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b235e77
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=UqCG9HQmAAAA:8
 a=_jlGtV7tAAAA:8 a=P5fTzTnWAAAA:8 a=JefcEGolqPUxQCu9M1IA:9 a=QEXdDO2ut3YA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=WMhvHrFGSISPJ_Yv1js4:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=3TqeXignvkjqxIi5C/q8IglybIRbZc6y3c/HOC2skds=; b=ssHZzvRjiTJp
	jjlEaBDZsecBUUXLa3WZkDIM+3bpW5z4Rqtox8h1pRCnBKUtEkoCvuxFCev5oD0j6Zt3QaA833zRJ
	SWvE9YrOqZd8UvNdo6CSNK1HCMHCxxApoieCk0iVJgJcHyGaUcqUY/HJ0/AHtoP/9e7qWl+4YoxrU
	MAd+SEu4c2LlflNB+XiavV/WzjTok2MnK7n/zZjyvUb/TAq4SgmDlzcVDuUDny8W3olWP7+VBV14j
	JvvkMA34IGT8ucVVGTom67OBEPB7XztjpzTla9P8hkp5bPUEWs+n+ziuxEUBd/NtgNK1osLe6OpzK
	0dPMRw3Q1HrPkL/r7VLJtA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34910)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xe2fm-00000000EJe-0Qh1;
	Thu, 17 Dec 2026 09:30:54 +0530
Message-ID: <a456d5c3-fb72-4b40-ae93-492ed9c40972@roeck-us.net>
Date: Wed, 16 Dec 2026 20:00:52 -0800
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
Subject: Re: [PATCH] hwmon: kfan: don't build up channel list manually
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
References: <SN1PR12MB2528EB625BDA1167959002E5A55D2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <SN1PR12MB2528EB625BDA1167959002E5A55D2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xe2fm-00000000EJe-0Qh1
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:34910
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIJGS/5PabmPEWRql6S/+5t9t5SnF1PSHLZa9ODkwNVSo6sWKmv6+KAhwnUIgCS63FG2dTdiBZFpPpK//YNSQaEVGiRRBz+KrUjdSCTpvwaCxZ6orbUK
 p/Wifrkk20i1U+QSgCiE7nBm963OzFRiNSfGORk075K7qkzc+f1e0sR6rGXKxA1L/vq/pCsq57sfpaY1bbJaYa/NmpJamqcKKdhdR7ZTVR803ymjpPeMu0ez

On 12/16/26 19:23, Victor Chernyakin wrote:
> This driver wants to conditionally set HWMON_F_INPUT on its
> fan channel. It currently does this by manually building up
> its channel list, but it's simpler to define a constant channel
> list and conditionally return 0 from hwmon_is_visible.
> 
> Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>

For my reference:

Reviewed-by: Guenter Roeck <linux@roeck-us.net>

I'll apply the patch after the upcoming commit window closes.

Thanks,
Guenter

> ---
> Tested by compiling.
> 
> ---
>   drivers/hwmon/kfan.c | 41 +++++++++++++++--------------------------
>   1 file changed, 15 insertions(+), 26 deletions(-)
> 
> diff --git a/drivers/hwmon/kfan.c b/drivers/hwmon/kfan.c
> index f353acb66749..89335899680e 100644
> --- a/drivers/hwmon/kfan.c
> +++ b/drivers/hwmon/kfan.c
> @@ -31,14 +31,6 @@ struct kfan {
>   	void __iomem *base;
>   	bool tacho;
>   	bool regulable;
> -
> -	/* hwmon API configuration */
> -	u32 fan_channel_config[2];
> -	struct hwmon_channel_info fan_info;
> -	u32 pwm_channel_config[2];
> -	struct hwmon_channel_info pwm_info;
> -	const struct hwmon_channel_info *info[3];
> -	struct hwmon_chip_info chip;
>   };
>   
>   static bool kfan_get_fault(struct kfan *kfan)
> @@ -150,11 +142,13 @@ static int kfan_read(struct device *dev, enum hwmon_sensor_types type,
>   static umode_t kfan_is_visible(const void *data, enum hwmon_sensor_types type,
>   			       u32 attr, int channel)
>   {
> +	const struct kfan *kfan = data;
> +
>   	switch (type) {
>   	case hwmon_fan:
>   		switch (attr) {
>   		case hwmon_fan_input:
> -			return 0444;
> +			return kfan->tacho ? 0444 : 0;
>   		case hwmon_fan_fault:
>   			return 0444;
>   		default:
> @@ -176,12 +170,23 @@ static umode_t kfan_is_visible(const void *data, enum hwmon_sensor_types type,
>   	return 0;
>   }
>   
> +static const struct hwmon_channel_info *const kfan_hwmon_info[] = {
> +	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_FAULT),
> +	HWMON_CHANNEL_INFO(pwm, HWMON_PWM_INPUT),
> +	NULL
> +};
> +
>   static const struct hwmon_ops kfan_hwmon_ops = {
>   	.is_visible = kfan_is_visible,
>   	.read = kfan_read,
>   	.write = kfan_write,
>   };
>   
> +static const struct hwmon_chip_info kfan_chip_info = {
> +	.ops = &kfan_hwmon_ops,
> +	.info = kfan_hwmon_info,
> +};
> +
>   static int kfan_probe(struct auxiliary_device *auxdev,
>   		      const struct auxiliary_device_id *id)
>   {
> @@ -206,24 +211,8 @@ static int kfan_probe(struct auxiliary_device *auxdev,
>   	if (status & KFAN_STATUS_TACHO)
>   		kfan->tacho = true;
>   
> -	/* fan */
> -	kfan->fan_channel_config[0] = HWMON_F_FAULT;
> -	if (kfan->tacho)
> -		kfan->fan_channel_config[0] |= HWMON_F_INPUT;
> -	kfan->fan_info.type = hwmon_fan;
> -	kfan->fan_info.config = kfan->fan_channel_config;
> -	kfan->info[0] = &kfan->fan_info;
> -
> -	/* PWM */
> -	kfan->pwm_channel_config[0] = HWMON_PWM_INPUT;
> -	kfan->pwm_info.type = hwmon_pwm;
> -	kfan->pwm_info.config = kfan->pwm_channel_config;
> -	kfan->info[1] = &kfan->pwm_info;
> -
> -	kfan->chip.ops = &kfan_hwmon_ops;
> -	kfan->chip.info = kfan->info;
>   	hwmon_dev = devm_hwmon_device_register_with_info(dev, KFAN, kfan,
> -							 &kfan->chip, NULL);
> +							 &kfan_chip_info, NULL);
>   	return PTR_ERR_OR_ZERO(hwmon_dev);
>   }
>   

