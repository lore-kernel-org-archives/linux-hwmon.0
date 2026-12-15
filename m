Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351547;
	b=NIPgM3lqEg2aPi5z5MTbHIlCphubDOd+ZMZOxVsDg8z5XRh8DpUxXprrhDSQqaXu4W7J
	 AVsDnZnAZe0eYFvJsB4K7h3jqEp17It929e9uSmrmOk206B1WNAEmQ2jJ8Glq7ebjq/9F
	 Ex8UQHR/IqWPgyDOC0CsIZIuDLYg4FGG1Vtvu7/nSmKJeUBCf5pksVb39boq7XgU5s1U0
	 62ei5FDRpNFvwfuJPlfZLOtr1NZ+8d52F7Aw+6L1LlWkGE6RN5g09XBA/5RxW23tXI6Xq
	 Dj/7xoAvn2V71Sb2EOXIUd+7MhVzzr85pe5olU7/0AnlHnxETqvH35wtth/l6B3zVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351547;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=GllLBjIFM9Dbhk7neXjN0D1YtjSUD0AS8CCJhsjxNWY=;
	b=Kmur7dlkx0FDIBGnOwtUdHhAYxrT3GnMVphQQHLUdEO9YwLCSP0T4S9/DL7Yb3IB1KCn
	 a7vqhvzmjQz5X2oNFaRpnqKMLie/w6FjYcByDJebc6cQSzzwfT4BonwakNS2i068AoKuU
	 b6tsngNtMV9i//cR+0afxgtcPjn6YhbD0QEsPwskCZEH3oIcFBhORFgLz084ZX5dwqQ5f
	 VKqRn2Qx7igowi/id4WMnrNmdnTsLrHsB5umWp0KJ64nrQRD0LVf8jWLp8GD+kJFVmeRe
	 QM4Lw5WIB3bBeD8lA/PTw76srnT5pCY6l17R36XbmkOberzYDdqigE08gT/c2iAZclg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKhkpomk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810B8606A31F
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 16:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKhkpomk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6EF1F01564;
	Tue, 15 Dec 2026 16:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351547;
	bh=GllLBjIFM9Dbhk7neXjN0D1YtjSUD0AS8CCJhsjxNWY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GKhkpomkiPDvDq8bNho1bFZ7z3MUGlZm7quHc5qhdsm3njzVHlo7SwKiqnT6kEmHx
	 R89YVAO9mTiB+K9OCBR/uilh47NU6p6uJpnU8bjIh3oBr8PyGfx+NqTRddwV7kENM7
	 /AklOBpUE0jvUFsTvc2r18nyq905x/sSSXDtQJwhULXmfJICZkzVbh5HRCj0tjl77E
	 paaT/VBJDdiyW8PbjYn8y+uscJZ2qsq7XoGdA26n1b7EX+Y9ZVHkfzEuUSS3NpSbFE
	 U2O+eZMOqYqqgFZ0UDs1xVSFXcycCy1+vKf6nj7SQptdi9K0eLGyr3o46ZhXHFZbaA
	 KsDoIwq0/XleQ==
Received: by pali.im (Postfix)
	id 0305B976; Tue, 15 Dec 2026 17:19:03 +0100 (CET)
Date: Tue, 15 Dec 2026 17:19:03 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Paul Granger <paulgranger60@gmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
Subject: Re: [PATCH] hwmon: (dell-smm) Add Dell OptiPlex Micro Plus 7010 to
 fan control whitelist
Message-ID: <20261215161903.dlg2deqrlhnvxljp@pali>
References: <20261215050258.15083-1-paulgranger60@gmail.com>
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
In-Reply-To: <20261215050258.15083-1-paulgranger60@gmail.com>
User-Agent: NeoMutt/20180716

On Tuesday 15 December 2026 00:02:58 Paul Granger wrote:
> The Dell OptiPlex Micro Plus 7010 needs to be whitelisted for the
> special SMM calls necessary for globally enabling/disabling BIOS fan
> control.
> 
> Tested on my own Dell OptiPlex Micro Plus 7010 running BIOS version
> 1.39.0, using a locally modified driver that forces the 30a3/31a3
> command pair: "echo 1 > pwm1_enable" followed by "echo 255 > pwm1"
> raised the fan speed from 1791 RPM to 3970 RPM, and
> "echo 2 > pwm1_enable" handed fan control back to the BIOS, which
> then brought the fan speed back down.
> 
> The 34a3/35a3 command pair was not tested.
> 
> Signed-off-by: Paul Granger <paulgranger60@gmail.com>

Acked-by: Pali Rohár <pali@kernel.org>

> ---
>  drivers/hwmon/dell-smm-hwmon.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
> index 991ca9fe463c..7c8b170a9a2f 100644
> --- a/drivers/hwmon/dell-smm-hwmon.c
> +++ b/drivers/hwmon/dell-smm-hwmon.c
> @@ -1600,6 +1600,14 @@ static const struct dmi_system_id i8k_whitelist_fan_control[] __initconst = {
>  		},
>  		.driver_data = (void *)&i8k_fan_control_data[I8K_FAN_34A3_35A3],
>  	},
> +	{
> +		.ident = "Dell OptiPlex Micro Plus 7010",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "OptiPlex Micro Plus 7010"),
> +		},
> +		.driver_data = (void *)&i8k_fan_control_data[I8K_FAN_30A3_31A3],
> +	},
>  	{
>  		.ident = "Dell Precision 5530",
>  		.matches = {
> 
> base-commit: 5fa67fc46bb2db7e9279449e4b0ca4e375511629
