Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844242;
	b=WYHvJFTHmWCzxEtk1LiEVAdkBeBC0NXnCOROvKvH7fYEvDzOCsnjeTrDkNXaUn/9h9ag
	 WNAfTI+hIYLq0MEypOVHs5f57+5USWUVxdzS/Blg0H98SFfyk6gFALGrMIhb+Iw41+mMQ
	 uIgjzQdpGfWgSHK+M2XOhNJ5kZfi0Y84pW8yGJggWU0EDopfxFoeMzvQIgTw9Ga06v2IH
	 wUbWFGhnE2qvqjhc2ZnSZjeSXbXqQttlrOdDqk47x5tQhiVcZ6BXIqFemP+As64UV+dNm
	 CfYTXZtcFBXI3zcV/9WvbIQKx4aQ4K+jCpo1T2/D9Q2Kc+rB/3BmuHlSTo8aFHkqd3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844242;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=3CXd+zgG0P8Fz2H3Z3QDZQC/wLTKzzS5b/W14ypztLA=;
	b=q+oT+UnF2B8hQbWyFE41EFEggdUL/koGMRpyMCgTBbHVj7//EeOofOL53e1tMtD5IQwi
	 FSUW1L02P2llBBVhQCnVB9e3zm0xRec4dWDYunPG2ZvygEyFunUMa+esx4itb675s/KZe
	 KXshkXaE5CyWwlVSXypRzKh1HMriTZKTrDVpCbxHIJAtuSTphKi5fMV77IXtWxFhZy1jR
	 ZFgYlo+1LOiUSeyoksuq9STyqBYJqFAbEiKTOTX4UTGth/UHVCazLWNfa4XgSxDrRvvEY
	 tiu3FDI5FyHXYtnw4pjENhW/6co4gXmZjqmGdADPN/LvNFJCMR6xJx7WhU88ipqZD1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=nZsfD1K0;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCD2606A33E
	for <linux-hwmon@vger.kernel.org>; Wed,  9 Dec 2026 19:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCD2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=nZsfD1K0
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id bMr3xkBsbAR1ibNGjxp2t6; Wed, 09 Dec 2026 19:24:01 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bNGixvxz2uGcDbNGjxFrrJ; Wed, 09 Dec 2026 19:24:01 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b19aad1
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=KtC3Zy30AAAA:8
 a=giNkhHB0dO8UgV2mFzcA:9 a=CjuIK1q_8ugA:10 a=ZiCp3jveahJobFVY1DVN:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=3CXd+zgG0P8Fz2H3Z3QDZQC/wLTKzzS5b/W14ypztLA=; b=nZsfD1K03dvHRWQBf5neYxx7pG
	1MYEVxLY/Gilwb19cxuOWAgqq95rgf6FaGKOQ6+0ndTHkTe2pgclfrTU4BQHAgESMYxrVQLCTtm0E
	YKUGaJM1qm87CIjm/lMXa/0S5oDB1Q5F49RFTbChHdRMTQOUpQbbUTrCn06dYKITvl9xjd9vPGWyE
	M1Iony4j6QeGb7r/Y5u7Okedmm5yf/A0j8uxPyAbWNRSpOdDn93+Sz80P4CfNQd1UIlYyLTO0Mxwt
	oJiN0PYerXlBxOKZMruU/+zs0Db6RiaWZn8Jk5qLkf0JVQJ0NDp3ckAwcafPgP0s14j5Kw8k8qyeW
	gndzEUEA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60676 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbNGi-00000000tB2-1JeJ;
	Thu, 10 Dec 2026 00:54:00 +0530
Date: Wed, 9 Dec 2026 11:23:59 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: wenswang@yeah.net
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	vjardin@free.fr, carl.lee@amd.com, ythsu0511@gmail.com,
	linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hwmon: (pmbus/mpq8785) Add support for MPQ8746
Message-ID: <fe589c31-4f3f-45d8-b88d-d07701e74925@roeck-us.net>
References: <20261209033521.1481417-1-wenswang@yeah.net>
 <20261209033636.1481658-1-wenswang@yeah.net>
 <20261209033636.1481658-2-wenswang@yeah.net>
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
In-Reply-To: <20261209033636.1481658-2-wenswang@yeah.net>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbNGi-00000000tB2-1JeJ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60676
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 9
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfN8+UzUSC0kwsJP56g60Rt1r5qsT40H36QAeeVLrhKfdGrfbhfb4PUTPRhIbAPv/Z6hxcPK3wk4U8agtKAqk+LzWl1tTjKTgutit4k/Jz6PVjTYmUuMw
 zPrO43Xm4Gb3/M5MpsQ7GP8LpFa/AZZKq1cZfkNQhMEjBLH7QZabi3W2zjtLVw+KjFiqDe9X0UkQNwk+uoLZTCkTjDJMZ9HfiLeJTbwX4J8qsunJYjHETyzo

On Wed, Dec 09, 2026 at 11:36:36AM +0800, wenswang@yeah.net wrote:
> From: Wensheng Wang <wenswang@yeah.net>
> 
> The mpq8746 has same pmbus register with mpq8785, so adding
> support for mpq8746 in mpq8785.c.
> 
> Signed-off-by: Wensheng Wang <wenswang@yeah.net>
> ---
> v1 -> v2:
> 	add support for mpq8746 in mpq8785.c
> 
>  drivers/hwmon/pmbus/mpq8785.c | 85 ++++++++++++++++++++++++++++++++++-
>  1 file changed, 84 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
> index bbde55028290..db07b1ae9471 100644
> --- a/drivers/hwmon/pmbus/mpq8785.c
> +++ b/drivers/hwmon/pmbus/mpq8785.c
> @@ -12,13 +12,17 @@
>  
>  #define MPM82504_READ_TEMPERATURE_1_SIGN_POS	9
>  
> -enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785 };
> +#define MPQ8785_VIN_OV_UNIT	8
> +#define MPQ8785_IOUT_OC_UNIT	16
> +
> +enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785, mpq8746 };
>  
>  static u16 voltage_scale_loop_max_val[] = {
>  	[mpm3695] = GENMASK(9, 0),
>  	[mpm3695_25] = GENMASK(11, 0),
>  	[mpm82504] = GENMASK(9, 0),
>  	[mpq8785] = GENMASK(10, 0),
> +	[mpq8746] = GENMASK(10, 0),
>  };
>  
>  static int mpq8785_identify(struct i2c_client *client,
> @@ -88,6 +92,80 @@ static int mpm82504_read_word_data(struct i2c_client *client, int page,
>  	return sign_extend32(ret, MPM82504_READ_TEMPERATURE_1_SIGN_POS) & 0xffff;
>  }
>  
> +static int mpq8785_read_word_data(struct i2c_client *client, int page,
> +				  int phase, int reg)
> +{
> +	int ret;
> +
> +	switch (reg) {
> +	case PMBUS_VIN_OV_FAULT_LIMIT:
> +	case PMBUS_VIN_OV_WARN_LIMIT:
> +		/*
> +		 * The resolution of PMBUS_VIN_OV_FAULT_LIMIT and PMBUS_VIN_OV_WARN_LIMIT
> +		 * is 200 mV per LSB, which is 8 times that of PMBUS_READ_VIN (25 mV per LSB).
> +		 */
> +		ret = pmbus_read_word_data(client, page, phase, reg);
> +		if (ret < 0)
> +			return ret;
> +
> +		ret = (ret & GENMASK(6, 0)) * MPQ8785_VIN_OV_UNIT;
> +		break;
> +	case PMBUS_IOUT_OC_FAULT_LIMIT:
> +	case PMBUS_IOUT_OC_WARN_LIMIT:
> +		/*
> +		 * The resolution of PMBUS_IOUT_OC_FAULT_LIMIT and PMBUS_IOUT_OC_WARN_LIMIT
> +		 * is 1A per LSB, which is 16 times that of PMBUS_READ_IOUT (62.5 mA per LSB).
> +		 */
> +		ret = pmbus_read_word_data(client, page, phase, reg);
> +		if (ret < 0)
> +			return ret;
> +
> +		ret = (ret & GENMASK(9, 0)) * MPQ8785_IOUT_OC_UNIT;
> +		break;

Does that mean that the current code for mpq8785 is wrong ?
If so, we'd need two patches: One fixing the code for mpq8785, and one
to add support for mpq8746.

If the code for mpq8785 is correct, the LSB updates need to be limited to mpq8746.

Thanks,
Guenter

> +	default:
> +		/*
> +		 * These registers are not explicitly handled by the driver,
> +		 * as a result, return -ENODATA directly.
> +		 */
> +		ret = -ENODATA;
> +		break;
> +	}
> +
> +	return ret;
> +}
> +
> +static int mpq8785_write_word_data(struct i2c_client *client, int page, int reg,
> +				   u16 word)
> +{
> +	int ret;
> +
> +	switch (reg) {
> +	case PMBUS_VIN_OV_FAULT_LIMIT:
> +	case PMBUS_VIN_OV_WARN_LIMIT:
> +		ret = pmbus_write_word_data(client, page, reg,
> +					    clamp_val(DIV_ROUND_CLOSEST(word,
> +									MPQ8785_VIN_OV_UNIT),
> +									0, 0x7F));
> +		break;
> +	case PMBUS_IOUT_OC_FAULT_LIMIT:
> +	case PMBUS_IOUT_OC_WARN_LIMIT:
> +		ret = pmbus_write_word_data(client, page, reg,
> +					    clamp_val(DIV_ROUND_CLOSEST(word,
> +									MPQ8785_IOUT_OC_UNIT),
> +									0, 0x3FF));
> +		break;
> +	default:
> +		/*
> +		 * These registers are not explicitly handled by the driver,
> +		 * as a result, return -ENODATA directly.
> +		 */
> +		ret = -ENODATA;
> +		break;
> +	}
> +
> +	return ret;
> +}
> +
>  static struct pmbus_driver_info mpq8785_info = {
>  	.pages = 1,
>  	.format[PSC_VOLTAGE_IN] = direct,
> @@ -114,6 +192,7 @@ static const struct i2c_device_id mpq8785_id[] = {
>  	{ .name = "mpm3695-25", .driver_data = mpm3695_25 },
>  	{ .name = "mpm82504", .driver_data = mpm82504 },
>  	{ .name = "mpq8785", .driver_data = mpq8785 },
> +	{ .name = "mpq8746", .driver_data = mpq8746 },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(i2c, mpq8785_id);
> @@ -123,6 +202,7 @@ static const struct of_device_id __maybe_unused mpq8785_of_match[] = {
>  	{ .compatible = "mps,mpm3695-25", .data = (void *)mpm3695_25 },
>  	{ .compatible = "mps,mpm82504", .data = (void *)mpm82504 },
>  	{ .compatible = "mps,mpq8785", .data = (void *)mpq8785 },
> +	{ .compatible = "mps,mpq8746", .data = (void *)mpq8746 },
>  	{}
>  };
>  MODULE_DEVICE_TABLE(of, mpq8785_of_match);
> @@ -155,8 +235,11 @@ static int mpq8785_probe(struct i2c_client *client)
>  		info->read_word_data = mpm82504_read_word_data;
>  		break;
>  	case mpq8785:
> +	case mpq8746:
>  		info->identify = mpq8785_identify;
>  		info->read_byte_data = mpq8785_read_byte_data;
> +		info->read_word_data = mpq8785_read_word_data;
> +		info->write_word_data = mpq8785_write_word_data;
>  		break;
>  	default:
>  		return -ENODEV;
