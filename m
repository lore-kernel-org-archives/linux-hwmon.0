Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490302;
	b=GiNW/cLFi6IMUEgaDhoCKE2pfuKRqunCvrSm1lQ5w0ObwmGseXEgvM13zUPoeN9HPTWC
	 MEveV0j22TTKL09TVIwqMGFLCEjMzuqX7F6lFjBdCk9kh2knmeacW7SC0EwgvPQtYpEVi
	 H0Ufk6NgcsqKkfKG4N7wnpkW+qztwAGSR7bIC27LeGNI6yWYyzfhgX/p6qEFNJlU7dsjI
	 kQSbWBknSVBDeqUmBFWBbyn9ctOA24ib6rucdXvO5Y7nv9LTc4FK/7BPjQOFpDdsWUirA
	 ZEbHcgIBoal/Uu/Wnfqg9GIDIjnQXtBkL5lPcjsFMCQ8it3eVPaE4EjfwGFD6v4EpTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490302;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=HNsVmmc/06OOZDuG7seHxC0aCSxpLNrU7ZDhPEJUQi8=;
	b=YXbdeWRbDr0fO5Xfz8aQfjVn/3Po4Y35IMchPC2YgRBsdG0Z0oNKBlm/c3/2kGTS0zlZ
	 TrB8vPAQ/afpionheDFYldqT8uECsggC3sw0xWe+6WocVc2x29dmUYBd+TJUI84w+rCua
	 YWDmwcH2aWNEYQ9j2kOMZJGtbH1bgJ4z5BGoSRHW1Isebx9/nHSFkE3IhNEL3+4dHHD+c
	 860i9zjLso/YQAOLy8wNjAkBnaYxhQh1sNxUYz9J9ifktHcOEIFxFZJQPqxTiA/vTp5B4
	 jpmBAc/0FcOKp8Mk2Zg2RZTIwk6yK4pqAoCVsgz4ugWk2yu9YpdYCrFQMfDVvMNORzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSoz0bWC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6A2606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 20:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSoz0bWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B198D1F000DA;
	Mon, 28 Dec 2026 20:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798490301;
	bh=HNsVmmc/06OOZDuG7seHxC0aCSxpLNrU7ZDhPEJUQi8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XSoz0bWCPQI4kYlTzx5DBXi4n3wz01MPKz4eLbSC1my09Ey21/BafiUORTDcd4ZSy
	 Deh1WpU1qETC2h3u3BiVenjQdxenagM+Pr5ebE3ewJfOK/bVz2611IE/T5WMBFtQyb
	 7ww9h0fsMnbgJF6X6hBIOvsqIV+4uetSpMJTsF6XFA9jsetg9xfrFoOkkHAopQSWtO
	 3Ec6r6TXZ/HP6qsMXTSmBXw2EP0081yVRLEg8B5qjxSSqwVjsBXMKyF1B+8tYUBwFX
	 y5M6l95XJ8UMFAT8/VmzVrmBGsCU+N/9YXx3f+0k+86g93txX8gmtcbd0WZQZi15jc
	 uU0Q0qNvI/R1g==
Received: by pali.im (Postfix)
	id C5FC3A34; Mon, 28 Dec 2026 21:38:18 +0100 (CET)
Date: Mon, 28 Dec 2026 21:38:18 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Armin Wolf <W_Armin@gmx.de>
Cc: linux@roeck-us.net, linux-hwmon@vger.kernel.org, james@jscardino.dev
Subject: Re: [PATCH] hwmon: (dell-smm) Add Dell OptiPlex 5000 to fan control
 whitelist
Message-ID: <20261228203818.vhrrlifl7ftmhvke@pali>
References: <20261228203419.317258-1-W_Armin@gmx.de>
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
In-Reply-To: <20261228203419.317258-1-W_Armin@gmx.de>
User-Agent: NeoMutt/20180716

On Monday 28 December 2026 21:34:01 Armin Wolf wrote:
> The platform firmware on the OptiPlex 5000 requires SMM calls
> 0x30A3/0x31A3 for switching between automatic and manual fan control.
> Add the machine to the associated whitelist.
> 
> Suggested-by: James Scardino <james@jscardino.dev>
> Tested-by: James Scardino <james@jscardino.dev>
> Signed-off-by: Armin Wolf <W_Armin@gmx.de>

Acked-by: Pali Rohár <pali@kernel.org>

> ---
>  drivers/hwmon/dell-smm-hwmon.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
> index fe2b65377d26..a6300cfb6abe 100644
> --- a/drivers/hwmon/dell-smm-hwmon.c
> +++ b/drivers/hwmon/dell-smm-hwmon.c
> @@ -1672,6 +1672,14 @@ static const struct dmi_system_id i8k_whitelist_fan_control[] __initconst = {
>  		},
>  		.driver_data = (void *)&i8k_fan_control_data[I8K_FAN_30A3_31A3],
>  	},
> +	{
> +		.ident = "Dell OptiPlex 5000",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "OptiPlex 5000"),
> +		},
> +		.driver_data = (void *)&i8k_fan_control_data[I8K_FAN_30A3_31A3],
> +	},
>  	{
>  		.ident = "Dell Optiplex 7000",
>  		.matches = {
> -- 
> 2.98.0
> 
