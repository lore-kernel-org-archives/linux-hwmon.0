Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609417;
	b=bYMRa3cpgPYegJY4bGHyYI1PQmC2plo1+uEeS1goyxqnT1snz5KWsMeaubPcENlgpaNi
	 vjjRh2EVtizuEcdUstyMuuiI0e5kviSm5sQa1bAZ334cMwSowmpHuyH9K9NYHQ+1QPCAN
	 zNS4X9UFnzoB+u+sPOuR5kz/4/9p3OwuM7Kzd31Xpdq+shMZQF3MSxLkZWsj62C8Hs4pY
	 F+lEukxtMuqjSxaQnFynGoe4X1UfrUnZBccqib7TOKZ77GbZwut97jQnfcOJ+VhTWTcxf
	 aeibN9Zlr51diJkx6fl9EGlJGgBH9ZHKvZtLoGxHeBRI0anSktNiKjrSUfvBM2cM4Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609417;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=wdzUF2bvRQdH8h3rLxkiWXDBLcvW8p3S7ON8bWjD4Lo=;
	b=q+EMXLSkLw/MnJK/t/jNCWoWUvb5TETeKbHxMJjMdFSe2NTYbbuGdIUTMIgsjP9Va+Dx
	 joLPW2uSjIK1onRKFFw7Q7iOLwM1uK1Go6LQ1ynGv9Bt+BGiyzSbIxWnBF/5jz3VvyaPa
	 4LpJKt9tqtDFXRl3iWoZyZqV74wY8a+FWbhkOxfBqz6nxz+11QzLaGTwodj6dj6TWcCnd
	 lmHN36sO+vjknzuFhnvMaBXD6Vzk3BdBrjusKWHIQfCQT7Ngt5vwfjDE/s8IN2MTPwnv8
	 IhKUKWS40KBVd59hyI4xoBCH3PNfn+LHW4/h0ACr1cnj8PKGjOABkAtI43lJOsAIHuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=VOXoQ4bX;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58444606A32F
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58444606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=VOXoQ4bX
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id eKWLxK3h4X1kweaKBxHDYH; Fri, 18 Dec 2026 15:56:51 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eaKAx6vVqhDA5eaKBxDsMg; Fri, 18 Dec 2026 15:56:51 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b2557c3
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=1XWaLZrsAAAA:8
 a=zvS-vDQw6cb3qTly-o8A:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=wdzUF2bvRQdH8h3rLxkiWXDBLcvW8p3S7ON8bWjD4Lo=; b=VOXoQ4bXIcqL
	B+nEMLZDikT3zEL5yo1dgCMO7HFqwumFEXTaEH4S6iOGIoonObCU8JO811ruKVWWFo1+m8nQ0kXIH
	clJ391alLxJEKt39WwrjY7xXpgzlMoTtcPoqvSmN21oTv8E1rmTJgRBqSGDt5blDb8XTFOogbNV8L
	3pPc1ZUSvgMdtDWoDW5dd4SF5mDWspXepCk1BPBs0ve/1l57G7kapy0AIO1KSUzetNnWqdZWC+zdS
	afyAHGC1m0pcQXSvJ54wiQbl46kHexsUkDlDdJ3NhdYtrh64Xsr1UIyz0E/dDBa79EmbOXQB+8qMH
	QPVcX5HbIBAgqz5KsHP9Kw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:59428)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeaKA-00000000Jhj-2Ml3;
	Fri, 18 Dec 2026 21:26:50 +0530
Message-ID: <8b1669c5-e85d-414d-852f-17132ee6e7b0@roeck-us.net>
Date: Fri, 18 Dec 2026 07:56:49 -0800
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
Subject: Re: [PATCH 3/3] hwmon: (pmbus/core) Select page 0 before reading
 registers on probe
To: Arthur Korn <akorn@google.com>
Cc: =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1797575971.git.akorn@google.com>
 <a91e0e585c3162306a1f745c61643505100b8609.1797575972.git.akorn@google.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <a91e0e585c3162306a1f745c61643505100b8609.1797575972.git.akorn@google.com>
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
X-Exim-ID: 1xeaKA-00000000Jhj-2Ml3
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:59428
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAK8f16t12IG+v6Tmh4bqCzaHybpwjWT0aMLQ9og78VLEoJ7iVA33k8e0B1QXxERbXI0NYP2/jUdzc35QGOkMTZ9/hPqMq/S05OUDdGxQ2MffqNTPOAN
 H3C6uUWZZGgxZ6/JjymOdnzhbre6xtHK1Z5LHXjx+yk5TZ5Tx0un16KuHs7xz3GQbjJac+/JxLq0qYNBKDuJnudKRiVK5eQ+a+PBqYrmDzyrtPAAsHwhq3Aq

Hi Arthur,

On 12/17/26 23:01, Arthur Korn wrote:
> pmbus_do_probe() initializes data->currpage to -1 and calls
> pmbus_init_common(), which reads PMBUS_CAPABILITY, PMBUS_STATUS_WORD (or
> PMBUS_STATUS_BYTE), PMBUS_WRITE_PROTECT, and PMBUS_REVISION directly
> before pmbus_set_page() is ever invoked.
> 
> Per PMBus Part II section 11.10, each page may offer the full range of
> PMBus commands, and manufacturers may also use additional pages for
> vendor-specific registers. If firmware or a previous driver leaves a
> device on a non-zero or vendor-specific page (for example 0x80), those
> initial probe reads can fail (causing probe to return -ENODEV) or latch
> PMBUS_WRITE_PROTECTED chip-wide from an unexpected page. Several chip
> drivers (such as bel-pfe and pxe1610) already work around this by
> writing PMBUS_PAGE = 0 before calling pmbus_do_probe().
> 
> Extract PMBUS_CAPABILITY / PEC detection into pmbus_init_pec() (also
> ignoring 0xff, which is invalid per PMBus Part II Table 7 and matches
> the PMBUS_REVISION check) and call pmbus_set_page(client, 0, 0xff) when
> info->pages is non-zero right after it, before reading status, write
> protect, or revision registers. Running after PEC detection ensures
> chips that require PEC on SMBus writes do not reject PMBUS_PAGE with a
> packet error (which pmbus_clear_cml_fault() does not clear). If a bogus
> non-0xff byte on the prior page falsely enabled I2C_CLIENT_PEC and
> pmbus_set_page() fails with -EBADMSG on readback, clear I2C_CLIENT_PEC
> and retry pmbus_set_page(). Once pmbus_set_page() actually selects
> page 0 (data->currpage == 0), re-run pmbus_init_pec() if I2C_CLIENT_PEC
> is still clear and PMBUS_NO_CAPABILITY is unset, in case
> PMBUS_CAPABILITY was unavailable or returned a bogus byte on the prior
> page.
> 
> Using pmbus_set_page() ensures that:
> - single-page devices without PMBUS_FORCE_PAGE_CHANGE are not issued a
>    PMBUS_PAGE write (avoiding NACK or STATUS_CML invalid-command faults),
> - devices with PMBUS_PAGE_VIRTUAL on page 0 are left untouched, and
> - drivers that discover info->pages later in ->identify() (such as
>    generic pmbus, which enters with info->pages == 0) are unaffected.
> 
> Other errors from this initial pmbus_set_page() call are ignored so that
> devices with WRITE_PROTECT set to PB_WP_ALL (0x80, which disables all
> writes except WRITE_PROTECT per PMBus Part II section 11.1) can still
> reach pmbus_init_wp(); data->currpage remains -1 on failure, and an
> unresponsive device still fails the status register check below.
> 
> This patch and commit message were drafted with assistance from Gemini.
> 
> Signed-off-by: Arthur Korn <akorn@google.com>
> ---
>   drivers/hwmon/pmbus/pmbus_core.c | 42 ++++++++++++++++++++++++++------
>   1 file changed, 35 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus_core.c
> index b7f2f0183..4289f21cc 100644
> --- a/drivers/hwmon/pmbus/pmbus_core.c
> +++ b/drivers/hwmon/pmbus/pmbus_core.c
> @@ -3033,6 +3033,19 @@ static void pmbus_init_wp(struct i2c_client *client, struct pmbus_data *data)
>   	}
>   }
>   
> +static void pmbus_init_pec(struct i2c_client *client)
> +{
> +	int ret;
> +
> +	pmbus_wait(client);
> +	ret = i2c_smbus_read_byte_data(client, PMBUS_CAPABILITY);
> +	pmbus_update_ts(client, 0);
> +
> +	if (ret >= 0 && ret != 0xff && (ret & PB_CAPABILITY_ERROR_CHECK) &&
> +	    i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_PEC))
> +		client->flags |= I2C_CLIENT_PEC;
> +}

I understand the reasoning for the added ret != 0xff (though that should really
be a separate patch), but ...

> +
>   static int pmbus_init_common(struct i2c_client *client, struct pmbus_data *data,
>   			     struct pmbus_driver_info *info)
>   {
> @@ -3046,15 +3059,30 @@ static int pmbus_init_common(struct i2c_client *client, struct pmbus_data *data,
>   	client->flags &= ~I2C_CLIENT_PEC;
>   
>   	/* Enable PEC if the controller and bus supports it */
> -	if (!(data->flags & PMBUS_NO_CAPABILITY)) {
> -		pmbus_wait(client);
> -		ret = i2c_smbus_read_byte_data(client, PMBUS_CAPABILITY);
> -		pmbus_update_ts(client, 0);
> +	if (!(data->flags & PMBUS_NO_CAPABILITY))
> +		pmbus_init_pec(client);
>   
> -		if (ret >= 0 && (ret & PB_CAPABILITY_ERROR_CHECK)) {
> -			if (i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_PEC))
> -				client->flags |= I2C_CLIENT_PEC;
> +	/*
> +	 * Select page 0 before reading status, write protect, or revision
> +	 * registers, as a device may be left on a non-zero or vendor-specific
> +	 * page prior to probe. Do this after PEC detection so chips that
> +	 * enforce PEC on writes do not reject PMBUS_PAGE with a packet error.
> +	 * If a bogus non-0xff byte on the prior page falsely enabled PEC,
> +	 * clear it on -EBADMSG and retry. Ignore other errors here (for
> +	 * example if PB_WP_ALL is set before pmbus_init_wp() runs);
> +	 * data->currpage remains -1 and an unresponsive device will still
> +	 * fail the status register check below.
> +	 */
> +	if (info->pages) {

I think this should be "info->pages > 1 || (data->flags & PMBUS_FORCE_PAGE_CHANGE)"
to limit the scope. Even then I would suggest to read the page first and check
if it is != 0 before changing it.

> +		ret = pmbus_set_page(client, 0, 0xff);
> +		if (ret == -EBADMSG && (client->flags & I2C_CLIENT_PEC)) {
> +			client->flags &= ~I2C_CLIENT_PEC;
> +			pmbus_set_page(client, 0, 0xff);
>   		}
> +		if (!(data->flags & PMBUS_NO_CAPABILITY) &&
> +		    !(client->flags & I2C_CLIENT_PEC) &&
> +		    data->currpage == 0)
> +			pmbus_init_pec(client);

I'll want to see evidence that this is necessary, given the extra
complexity. It requires that a multi-page chip does not support
PMBUS_CAPABILITY (or uses it for some other command) on the selected
page, which is highly unlikely. I am all for defensive coding, but
there should be a reason to do so.

Also, it will be executed, for example, if a single-page chip with no
PEC support does not support the page command (which is likely).

Thanks,
Guenter

