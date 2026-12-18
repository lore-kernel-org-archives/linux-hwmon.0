Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611216;
	b=puhBB6lbbV91GF224WqCwWuEitjkzClYqxu8lggljCFwCcZIaoJeujDdHPuIX/buHBjm
	 K4irA7vmjbsHniNlfLw+HA9n5beZuqNQpV8aIjeLSn60PWGGvkhN5Y7xPwj5CYYZfWbbc
	 tRhxnH22dP5ht4CEGgDLh4MGD+VtcEfShPqQrmLwNkxNwISVpiwVW4fHqH3l7EJPmHbr+
	 j9LoDpKkIpAJlN7jdcnzsb5zDZSYS/UFR3LyTN8qa89P/fq17e3FzccIUnkqfZewCnmlp
	 CIMyoDKBO/HejdbGfJSU2yuhFkDnLbalGNMeEwE59QkOpT6qx6dWOuC4thSWSggZx7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611216;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=y3meNyx8v31GgO2djLiQMdzMMsEqDjLddjlQ94d11V4=;
	b=TF1zP3JuWwGUICmAaiaoA5PjMFeIukk59HVUTWs7Xigu4x0cy3+MTSoaYWth1G9iS//h
	 zkgKEO8Y5iEDiy+8+vFgiNXOWIj0EL2lLLvztEj40ORPczYNlmsXRSRXxAyI2iOCJKhq4
	 spVRVslO4llcLVyXmXihTHJpcUkGj/C5B5KUxt5a9VDIhQTmB2fZv7PCE62Yu/YYko5df
	 uuZHOKKan4j1ozA4OZQJ3J2slA977f1k3UiUSDLDMx8uLcfwiEPSijPtYShXmCTRQRzjR
	 NDonuQ+qisxrucHHkijJyWv3MRoh4eA+bEPnTD5B/lBqQcWrdHLpHQX+3Yp8wU/NYVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=EeNgWMp1;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC97606A33E
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 16:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC97606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=EeNgWMp1
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id eZETxNnXjX1kweanHxHVpA; Fri, 18 Dec 2026 16:26:55 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eanGxXcI6dTimeanGxvh5h; Fri, 18 Dec 2026 16:26:54 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b255ecf
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=1XWaLZrsAAAA:8
 a=NAbL8h5mfgsfgVnp_xUA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=y3meNyx8v31GgO2djLiQMdzMMsEqDjLddjlQ94d11V4=; b=EeNgWMp1E8Y6
	+Panki6utPsEWeJ0zWRBKg1UQ9JwbTLKwXwrMUkbwqFb9WV++QgtU+Pc59Aj+2WXw6bZoB/cdR39R
	Y7Mz4dhHbpem2rPIsYPwLgWWdG8UlTaudtxPeJ/TDXfLBX6kux+gsDS2JYt0tTbgdhWrjSh6OdHSW
	G6jAVk8Vtfefx5pd2UZY+NXgqLxaDyu2pin4535oTz4HKKgmV+qbePefZsOO/nwIBhfj1hh9JyQTo
	mE8v0FsJmGrSK3UXfprmwmEBK0qNEK5fOsH4CqaLoGi1Fcsk975gi9LgPn33byRJb838rqUQ/mvBN
	GJGS2y5DWaqCtpQU8FCufA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51596)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeanF-00000000XFy-3zwj;
	Fri, 18 Dec 2026 21:56:53 +0530
Message-ID: <c46b5140-8cdb-468b-a365-894271ca3c78@roeck-us.net>
Date: Fri, 18 Dec 2026 08:26:52 -0800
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
Subject: Re: [PATCH 2/3] hwmon: (fsp-3y) Mark pages as virtual and route all
 ops via set_page()
To: Arthur Korn <akorn@google.com>
Cc: =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
 =?UTF-8?B?VsOhY2xhdiBLdWJlcm7DoXQ=?= <kubernat@cesnet.cz>
References: <cover.1797575971.git.akorn@google.com>
 <9379cf4ea5be5e777fb860a724445a9c13ebcad7.1797575972.git.akorn@google.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <9379cf4ea5be5e777fb860a724445a9c13ebcad7.1797575972.git.akorn@google.com>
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
X-Exim-ID: 1xeanF-00000000XFy-3zwj
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:51596
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfG2nenvKhun8TOxdDG1r5croHwLnZMiAChEQnRQf8xiQ0/Bf2hDpqLma5fet+t4/D/5l3x+aLlzOhy7o1ybV7rF3ApbLwMwI7glGbsWEGrxJqDmltyNf
 IcKxXH5ys6c2iPgJIa3cs2BBItaDaLU3FrTGwq5w58SpHql9p2py8Tk5xI/z755YEi5ba0PNl3QVxdQ4UiptErdx5TSCyB6rcropaTCCsNhThc5r/40oC0pP

Hi Arthur,

On 12/17/26 23:01, Arthur Korn wrote:
> fsp-3y maps logical pages to non-contiguous hardware PMBUS_PAGE values
> (0x00, 0x10, 0x11, 0x20), caches the active page in fsp3y_data->page,
> and waits 20 to 30 ms after switching pages in its own set_page() helper
> because these PSUs return stale values during that settling window.
> 
> Mark all fsp3y_info pages with PMBUS_PAGE_VIRTUAL so pmbus_core does not
> issue unmapped, undelayed PMBUS_PAGE writes via pmbus_set_page() behind
> the driver's page cache. Also implement read_block_data, write_byte,
> write_byte_data, and write_word_data wrappers that call set_page() first
> so fallback paths in pmbus_core (such as fault clearing, STATUS_CML W1C,
> and debugfs block reads) always select the mapped hardware page and
> keep fsp3y_data->page synchronized.
> 
> Translate -ENODATA from i2c_smbus_write_byte_data() in set_page() to
> -EIO so a failed page switch cannot trigger the _pmbus_*() -ENODATA
> fallback and execute the transfer on a stale page.
> 
> Fixes: 1734b4135a62 ("hwmon: Add driver for fsp-3y PSUs and PDUs")
> 
> This patch and commit message were drafted with assistance from Gemini.
> 
> Signed-off-by: Arthur Korn <akorn@google.com>

Fixes: should come just before Signed-off-by:. I guess that applies to
all patches of the series.

Other than that, I question the need for this, or at least part of it.
It assumes that the functions are actually called and that paging is needed
on them. Someone with access to the hardware will need to confirm.

Thanks,
Guenter

> ---
>   drivers/hwmon/pmbus/fsp-3y.c | 68 ++++++++++++++++++++++++++++++++----
>   1 file changed, 62 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/hwmon/pmbus/fsp-3y.c b/drivers/hwmon/pmbus/fsp-3y.c
> index acce713a1..27f1ecfae 100644
> --- a/drivers/hwmon/pmbus/fsp-3y.c
> +++ b/drivers/hwmon/pmbus/fsp-3y.c
> @@ -86,7 +86,7 @@ static int set_page(struct i2c_client *client, int page_log)
>   	if (data->page != page_real) {
>   		rv = i2c_smbus_write_byte_data(client, PMBUS_PAGE, page_real);
>   		if (rv < 0)
> -			return rv;
> +			return rv == -ENODATA ? -EIO : rv;
>   
>   		data->page = page_real;
>   
> @@ -169,6 +169,53 @@ static int fsp3y_read_word_data(struct i2c_client *client, int page, int phase,
>   	return rv;
>   }
>   
> +static int fsp3y_read_block_data(struct i2c_client *client, int page, u8 reg,
> +				 char *data_buf)
> +{
> +	int rv;
> +
> +	rv = set_page(client, page);
> +	if (rv < 0)
> +		return rv;
> +
> +	return pmbus_read_smbus_i2c_block_data(client, reg, data_buf);
> +}
> +
> +static int fsp3y_write_byte(struct i2c_client *client, int page, u8 value)
> +{
> +	int rv;
> +
> +	rv = set_page(client, page);
> +	if (rv < 0)
> +		return rv;
> +
> +	return i2c_smbus_write_byte(client, value);
> +}
> +
> +static int fsp3y_write_byte_data(struct i2c_client *client, int page, int reg,
> +				 u8 byte)
> +{
> +	int rv;
> +
> +	rv = set_page(client, page);
> +	if (rv < 0)
> +		return rv;
> +
> +	return i2c_smbus_write_byte_data(client, reg, byte);
> +}
> +
> +static int fsp3y_write_word_data(struct i2c_client *client, int page, int reg,
> +				 u16 word)
> +{
> +	int rv;
> +
> +	rv = set_page(client, page);
> +	if (rv < 0)
> +		return rv;
> +
> +	return i2c_smbus_write_word_data(client, reg, word);
> +}
> +
>   static struct pmbus_driver_info fsp3y_info[] = {
>   	[ym2151e] = {
>   		.pages = 2,
> @@ -177,26 +224,35 @@ static struct pmbus_driver_info fsp3y_info[] = {
>   			PMBUS_HAVE_PIN | PMBUS_HAVE_POUT  |
>   			PMBUS_HAVE_TEMP | PMBUS_HAVE_TEMP2 |
>   			PMBUS_HAVE_VIN | PMBUS_HAVE_IIN |
> -			PMBUS_HAVE_FAN12,
> +			PMBUS_HAVE_FAN12 | PMBUS_PAGE_VIRTUAL,
>   		.func[YM2151_PAGE_5VSB_LOG] =
> -			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT,
> +			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT | PMBUS_PAGE_VIRTUAL,
>   		.read_word_data = fsp3y_read_word_data,
>   		.read_byte_data = fsp3y_read_byte_data,
> +		.read_block_data = fsp3y_read_block_data,
> +		.write_byte = fsp3y_write_byte,
> +		.write_byte_data = fsp3y_write_byte_data,
> +		.write_word_data = fsp3y_write_word_data,
>   	},
>   	[yh5151e] = {
>   		.pages = 3,
>   		.func[YH5151E_PAGE_12V_LOG] =
>   			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT |
>   			PMBUS_HAVE_POUT  |
> -			PMBUS_HAVE_TEMP | PMBUS_HAVE_TEMP2 | PMBUS_HAVE_TEMP3,
> +			PMBUS_HAVE_TEMP | PMBUS_HAVE_TEMP2 | PMBUS_HAVE_TEMP3 |
> +			PMBUS_PAGE_VIRTUAL,
>   		.func[YH5151E_PAGE_5V_LOG] =
>   			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT |
> -			PMBUS_HAVE_POUT,
> +			PMBUS_HAVE_POUT | PMBUS_PAGE_VIRTUAL,
>   		.func[YH5151E_PAGE_3V3_LOG] =
>   			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT |
> -			PMBUS_HAVE_POUT,
> +			PMBUS_HAVE_POUT | PMBUS_PAGE_VIRTUAL,
>   		.read_word_data = fsp3y_read_word_data,
>   		.read_byte_data = fsp3y_read_byte_data,
> +		.read_block_data = fsp3y_read_block_data,
> +		.write_byte = fsp3y_write_byte,
> +		.write_byte_data = fsp3y_write_byte_data,
> +		.write_word_data = fsp3y_write_word_data,
>   	}
>   };
>   

