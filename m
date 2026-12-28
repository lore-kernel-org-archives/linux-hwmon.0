Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489083;
	b=v7/W5uPuoGvgwHtcdrLRaWCm8Vd/ahlVPVZ9KSd+bUsMRbg3c+ZCkEk2SNJ/6wRFbBC/
	 n9fTDoBBo6JcaPlUPutoaJaueU7ZZMHGo5nDGnkaiFISxvsENkevJ0acS1FmurYeHQUXg
	 /KHz8BwdeCSCdbacMxqpeXx0RJjxEbs0Nzw2QHvrNo12ZaAn5H1vE/5iIC7VniT3oEQHa
	 T6eM6Vykf3VUpi2tT7DTU9ZK9x/269CJx1D+BFi2N6xVdMUihgaFx1aI3IE/xl5OL0iKX
	 2+PfWcQBhIF8QwqYuZnwG4f5WZsqgHP1xO/hnXyJGDYBgJJnIOJJRGOemgTcUSh/1Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489083;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Vn9HXmBsTCkX98f883i7McxNijHCxV9L1Y9UekfnGME=;
	b=gXhSUyAF6UxObmhpOwi/2PY3R8ZQpMh8pqOB1gpHG75D0ZAqQSAFi3f0VPN4ZOjMwKNx
	 peBndV4mOTxnx/fh+/wyb5Ej1AoirdMSFdU2NsoTm9ORCXYccbABv62ASxE/oIt9dZA/m
	 G4RsFhWQEEMmKkt7VxmYRT2TYmCh57GIph3A7kTHMP0R0KvyjL2jLEXq8EsAJIPMMjP8p
	 S0lBriS6DqH1H3Z4FINdj0fQwHtsydATtm3PxIie4t4zgJVhYhog1K96BlTIKV1DOqMnm
	 XrEyWNOWyCj5/Y81BVU+V7DjCaUF8dTeWSTFBf9xDJxkde6uUJL7Vund0V4qPVX2KNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="W/N162Dj";
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C24606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 20:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=W/N162Dj
DKIM2-Signature:  i=1; m=1; t=1798489079;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:IoeHWqg0VFabtG9NJiqDcjSFa4Cf
   pwf5PjjvUonnUdSZDDg6SVPWBFX94P32X37ztml0y8AO+FqrfdNWVQJgwvWzC7qoO2aSDd2/D+S
   Tu/7JnBlz1o2gXYm62o9nG0l4+k/EeipVtBf17nilEWoXYiUugacOD8qk99Ywc70Ss8em7LXvtK
   kBRz3fPBUZeGtYVEOoah4uA8es6ZFP7FtUMTkWDUZdBjTfitwv7hphIUSkuieYm1/v0wvpm8aHH
   zfJmged61nkzMtMON9ONaz0r/PnBEJAVlIreSX+LESzuR8x6xfEU8UAbYRMBX0XohfMlXWerLkA
   NCspWVeywFiHiA==;
Message-Instance:  m=1;
 h=sha256:
   QUms15z3bTXk19Cn2hYZtKQc/icU3QoC9EjsvQqvCBA=:
   IDeILBh8JuI0CfO9YdxmeWcpUt5fG9cnjDrvUAPFkmw=,
  sha512:
   gj4byBv8GSB9x5YH5MsWOIQCrZxQRymMxdNbpieEf81OrRQQqVfdUiTN3mgyLv3qDVgF/4ZtI03+wkqRrw09ww==:
   MlbVZq5f3xX8zWdVrIqtk8sw2RB8ak/Qoo/76fXRda0ZJw325jsxjxydNVGBi6sJNKFb9y7scDc8prl9ivPyUA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798489076; x=1799093876; i=w_armin@gmx.de;
	bh=Vn9HXmBsTCkX98f883i7McxNijHCxV9L1Y9UekfnGME=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=W/N162DjxFx/RoiVr/vNjYxE5xgfnSpMnNnPMfUgw8WwNaSpznFwROb+Vcjh97Pb
	 OEE4EGa8DBBu8/Y9ydH5LHFOc1roA8jD0K7ls7KRphlS4WfOtWpRsnrxLmEgFDhrP
	 wnQOCk+XTbxnA5TMaaDpsiD57mys8Q3GViKCMRi8uh8gjIyzn98ICRQetZ1KKchpk
	 LIFgW4/8v0vR8S+iGu3xtfUQLzoi0gqoyNGAtqcyMjLSpxF2762ycTVabwzWQFTu5
	 WaHBOwYh/fcz7rznCtVo7gQI3befAdsQPia0yVbhxKNabUn18sNREXzMwDICwyQ9v
	 BInRie/HocZUr8yMLg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MRTN9-1xwnjt1DoD-00PzMz; Mon, 28
 Dec 2026 21:17:56 +0100
Message-ID: <c4de7273-e312-492e-a92e-e8203d9a223a@gmx.de>
Date: Mon, 28 Dec 2026 21:17:55 +0100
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
Subject: Re: [PATCH] hwmon: (dell-smm) Add support for Dell OptiPlex 7070
To: tom@tom-fitzhenry.me.uk, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
 Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
References: <20261229-dell-smm-optiplex-7070-v1-1-9ffc4795b47b@tom-fitzhenry.me.uk>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261229-dell-smm-optiplex-7070-v1-1-9ffc4795b47b@tom-fitzhenry.me.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:MyYYw+C6gy6TeT/d3954raplKSpUmlj6BdxfyL2F9TwSIfmCdlZ
 1cUFaVBZGkm0+OVB5Hz2mcgSXA5Knrj/T5dKrwPb/7+LTeih9O0hEI9DhGvenbSMzm2i94a
 M51XdIhClUFrGc4cmqYJ+t8KseVnmRTAmsfzraDZjBmlWhSnHjzXn7EcmV/EV/bOClFhEUQ
 RQvHhnckVKOZAsgB2irVA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:z5oNEOcMXRQ=;8RWqnoDW24yIwryV57Cs0GRTc5+
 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
 rILTYS+J8TbgqDHDxS/ZAL93

Am 28.12.26 um 16:42 schrieb Tom Fitzhenry via B4 Relay:

> From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
>
> Add OptiPlex 7070 to i8k_dmi_table so the driver loads without
> ignore_dmi=1.

Reviewed-by: Armin Wolf <W_Armin@gmx.de>

> Signed-off-by: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
> ---
> Drafted and staged with AI assistance (Antigravity); reviewed and tested
> on a Dell OptiPlex 7070.
> ---
>   drivers/hwmon/dell-smm-hwmon.c | 7 +++++++
>   1 file changed, 7 insertions(+)
>
> diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
> index 5963f908972f..38cd60af1fcb 100644
> --- a/drivers/hwmon/dell-smm-hwmon.c
> +++ b/drivers/hwmon/dell-smm-hwmon.c
> @@ -1326,6 +1326,13 @@ static const struct dmi_system_id i8k_dmi_table[] __initconst = {
>   			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "OptiPlex 7080"),
>   		},
>   	},
> +	{
> +		.ident = "Dell OptiPlex 7070",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "OptiPlex 7070"),
> +		},
> +	},
>   	{
>   		.ident = "Dell OptiPlex 7060",
>   		.matches = {
>
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261228-dell-smm-optiplex-7070-6ff6f4684b27
>
> Best regards,
> --
> Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
>
>
>
