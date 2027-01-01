Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843652;
	b=ViFlMQm4iczAWIGjuCMgL21GFqy7Q6KChMyymOAcmKiGEMgciGKGgcbKFoMtR2O7Ojh/
	 A3qUr9RrnEFeOTSiSNu8SP7ZnjKdWateVVpbqJ50XnnUocpGmSddH6h+ArNk7IHviGtjg
	 QiOm/Ro5Wjd3pxxMFAVcjQA1fegrg0zsp0SZZ6l1dW5W4u1d28kPnPRMluxiFiMXlcW/V
	 sN1B5Tzo5xuEaArLMyKVag9iuvdq6Vk0yINw/hqp4jS6+5U/5/NZaTFCj2XbEY2BU9+ow
	 +VlFtuTqEmdfNscI+V1ONvRJQBKQhyyAmq3+/OtmSSv1vG7cQhM3w3a/ZpLkQptYogg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843652;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=rag3qhaiH49XCpA1/nlLZ4keeSlJalDrkEVcf31U/68=;
	b=0+jNszoat1/gHWb9o8vZmsqgZPB0q9CSFKHd56eFoe8plqX+D47Rn196ok5LKrzkOXiz
	 FwIhULedRphFqSLwrBQTGr+K21qc/0edPLdDhCTlpa/joRZqIKKK8qqtiTAGVqkWqp59E
	 ddS3WCDChhfL3JtB1t2ePtRFtF/+4gkZ4TLnE0ALaSML7w1CUUjLJZSs8PKVfPZaglBCI
	 d2ihaTsTS2LfktNSHJuMRk3Ymp4K54kneJWCfG5l7dDyD4rzcEmOfSQAuaCZCqu0+IPaT
	 x/lMaPuSUVJiZCiK+sLf20Iv2VefLJsqLiNv1SpBgY3p3mK/i0Bh97GXrv2Oin0qhXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fob57ajP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6DD606A31F
	for <linux-hwmon@vger.kernel.org>; Fri,  1 Jan 2027 22:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fob57ajP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54EB01F000C4;
	Fri,  1 Jan 2027 22:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798843652;
	bh=rag3qhaiH49XCpA1/nlLZ4keeSlJalDrkEVcf31U/68=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fob57ajPmLuJOITAr61E1v2SM1vHvj4OGRtHMuVduZm+3ON+RI6ZZU7B5/s9y09SU
	 jREYpv68XfbpSKPqjBw6d5SI5vNBKtfK/TQyHCHQvY57FIRIs7WUB09gXzagGaOVxo
	 jYvpoLOqf9V9CiiSBsVoZqOEeaGSRQRHG+XIPsgaBOqEv5N2rLGO6ZcbLUbwb1zOp0
	 kJ/lPmqjhIs657LxR7h0zRHXitljEh+U61qVOMeBkkNFntLfPVni9y2zx3/t3oxp0R
	 3unIHL6lWXb2XqXyuPOlt/m96o2Z0F4fLlOnCAOe/AUpzHYK9C47zN8T3wl5WgvIUz
	 f+2Ov4ycHhkig==
Received: by pali.im (Postfix)
	id B146B89D; Fri,  1 Jan 2027 23:47:29 +0100 (CET)
Date: Fri, 1 Jan 2027 23:47:29 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Armin Wolf <W_Armin@gmx.de>
Cc: linux@roeck-us.net, linux-hwmon@vger.kernel.org, pedro@innecco.com
Subject: Re: [PATCH] hwmon: (dell-smm) Fix fan multiplier on the Dell XPS 17
 L702X
Message-ID: <20270101224729.krthztkxlsgfxxyj@pali>
References: <20270101224309.11443-1-W_Armin@gmx.de>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20270101224309.11443-1-W_Armin@gmx.de>
User-Agent: NeoMutt/20180716

On Friday 01 January 2027 23:42:57 Armin Wolf wrote:
> The Dell XPS 17 L702X does not support I8K_SMM_GET_NOM_SPEED, so
> we cannot automatically detect the correct fan multiplier. Add
> a manual config entry for this machine to ensure that the fan
> speed multiplier is still set to 1.
> 
> Reported-by: Pedro Mac Dowell Innecco <pedro@innecco.com>
> Closes: https://lore.kernel.org/linux-hwmon/CAMPEZVKJFg4WoA2rDEYX+SGEYkx5hfmZtqYztcsXz=0-M_vMzQ@mail.gmail.com
> Tested-by: Pedro Mac Dowell Innecco <pedro@innecco.com>
> Signed-off-by: Armin Wolf <W_Armin@gmx.de>

Interesting bug. I'm surprised that new machines are broken in this way.

Acked-by: Pali Rohár <pali@kernel.org>

> ---
>  drivers/hwmon/dell-smm-hwmon.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
> index a6300cfb6abe..96bee3c171b0 100644
> --- a/drivers/hwmon/dell-smm-hwmon.c
> +++ b/drivers/hwmon/dell-smm-hwmon.c
> @@ -1434,6 +1434,14 @@ static const struct dmi_system_id i8k_config_dmi_table[] __initconst = {
>  		},
>  		.driver_data = (void *)&i8k_config_data[DELL_STUDIO],
>  	},
> +	{
> +		.ident = "Dell XPS 17 L702X",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Dell System XPS L702X"),
> +		},
> +		.driver_data = (void *)&i8k_config_data[DELL_XPS],
> +	},
>  	{
>  		.ident = "Dell XPS M140",
>  		.matches = {
> -- 
> 2.98.0
> 
