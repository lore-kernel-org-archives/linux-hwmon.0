Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473937;
	b=v+jqLFg52i9MHxfljn5qWP4eupm8waELjDat9p/JYM4aqlJ8GM+zxeRNfxKL2WPaRuta
	 7tHPp79iK9uASLp16vW0gC0RWiYwHpVG3bL+1VHzVOWtRQiO8D8zpm6bH5S+p8jR1UUZt
	 i7wyr2xb4mfEz1B0ibN7JqQjVhGFiu6hNYABN8Ysm0lQ4jcrzL/5CQYcDGteAtjnRG06C
	 ii/P+UDuRF6QJRWjywDglPO5xbgRr2IrBX8Jao/VW3hqms9VrK5ds+3TK7RI7VN4uV/gA
	 DT61nazoZtmqZSX2S2m+/3Gt8fiEIII6ibBStvNiYDyR8e9alp+ACS77mUfBhzoQoHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473937;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=pRt4Ia0AWS3OsKhTRAhSebnd2dztwe7u9mngm90huKY=;
	b=jO39pw+mE4CW6PZCooEY0gf1ajKiVNRJBGadmR04RQwhQgoBOIDWD0WtyTJ6rxO4MW8w
	 V7fyK0SOvxnXxVq/oZjqRNuXgZSx/bza9y9qhwFydJkuwR38eyu/3fNGR2zirK/K8XxM9
	 +SJwom8u4AJCgafiKW3QPukZiGH11cfpSd6Bij34cnXpVNctfvdSQeSUFH1Zvs6wOufc9
	 qMSzkPRQ/5m2SFb3NC/YIX2HGrMZ7Jk1zXQWhupumQSaKpPOxa8d1zOWdY6aSqfa05uOp
	 pTNamDdDU4/PmzV+k+Urih3wq517LeC957m5K4SfHXUumcBKIs0/p80DqqcHo0pxs0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqgBxkwq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E20606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 16:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqgBxkwq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E83531F000D9;
	Mon, 28 Dec 2026 16:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473937;
	bh=pRt4Ia0AWS3OsKhTRAhSebnd2dztwe7u9mngm90huKY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EqgBxkwqHCXj3qfVS5AGNta4LwSjdbREmNsfub401/VMGmPuzfNRbo1hcOYuCIvRb
	 rnbYhlMuwqcP4cgQWCkqV4REzPctzKcBWPmDlFtSxMGupKnesUOA5NqmKi8C+yCmZ4
	 ZXfL88d9zzuUo0QDfRY1D8YcpANIA2MK+W9/smLbcc8LcDbSkKugc5ClcDa+CZ/P2f
	 eE8Hr7lpbiDxjgYo8U2JCU+zzCogcYsi7NrL3LPJpO3hB6gsIEJrXxqyCwDmuOjzdh
	 a8m3c/xIeHTcojKpd8uzUsRIj5zOpZz/G1YyWvH9ZY3WpK8JKjGV02K2P9tUcHIa4T
	 ZAAjTnEYkSfMw==
Received: by pali.im (Postfix)
	id 016B4A34; Mon, 28 Dec 2026 17:05:33 +0100 (CET)
Date: Mon, 28 Dec 2026 17:05:33 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Tom Fitzhenry via B4 Relay <devnull+tom.tom-fitzhenry.me.uk@kernel.org>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org,
	Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
Subject: Re: [PATCH] hwmon: (dell-smm) Add support for Dell OptiPlex 7070
Message-ID: <20261228160533.d6htmf6253t3viqi@pali>
References: <20261229-dell-smm-optiplex-7070-v1-1-9ffc4795b47b@tom-fitzhenry.me.uk>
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
In-Reply-To: <20261229-dell-smm-optiplex-7070-v1-1-9ffc4795b47b@tom-fitzhenry.me.uk>
User-Agent: NeoMutt/20180716

On Tuesday 29 December 2026 02:42:20 Tom Fitzhenry via B4 Relay wrote:
> From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
> 
> Add OptiPlex 7070 to i8k_dmi_table so the driver loads without
> ignore_dmi=1.
> 
> Signed-off-by: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>

Acked-by: Pali Rohár <pali@kernel.org>

> ---
> Drafted and staged with AI assistance (Antigravity); reviewed and tested
> on a Dell OptiPlex 7070.
> ---
>  drivers/hwmon/dell-smm-hwmon.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
> index 5963f908972f..38cd60af1fcb 100644
> --- a/drivers/hwmon/dell-smm-hwmon.c
> +++ b/drivers/hwmon/dell-smm-hwmon.c
> @@ -1326,6 +1326,13 @@ static const struct dmi_system_id i8k_dmi_table[] __initconst = {
>  			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "OptiPlex 7080"),
>  		},
>  	},
> +	{
> +		.ident = "Dell OptiPlex 7070",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "OptiPlex 7070"),
> +		},
> +	},
>  	{
>  		.ident = "Dell OptiPlex 7060",
>  		.matches = {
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
