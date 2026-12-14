Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271223;
	b=bP963d5ExcqfmczWlX6azgF0r/sKm0bc4Fwuw+jdgv0x3a8zdcCctkv2iS8W4O+1UpHI
	 Ut9gD+K3ok55JogE276hNM4lODkRWTqhOQQU8cZXBx/gzbambnnoYgHVDzrb9TRuzfefe
	 /MdFIXZTfwKoV+rX8s/qjGU97ajhVHCCku786RB3F7xatS/z3RUq/0iCViKL3mXiJPZE/
	 ifbDhgnFe9W5U32NFwaxyeVjG4yzuLxQNYAfmJHxQt58Kkx2ULfXOwoYcbULWCRM37Hg/
	 QEWctZYHCoWoa5xlwu1Ulck7jCsHvbvOJ16mCLi8Ky92ZFx55dxI0uyYGXKoHKAXhqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271223;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=bg9eYc4JxRMIKVG0csVQR/3kcztU7sStE0FEYOXH4MQ=;
	b=hpfnTsaPfwvUXpcIztqQ8K1+GFhPJur2Ubety5fOUsnPJJq762WKxcz24IPh4caHaZkI
	 PkFGB7Q0LkKMPX7Pp1opwginjFpGCqQOk0S1DTd8o4pIal5Tahywkst+r2TpSA37yZ5sA
	 lWDWN7E+wgCP8bUw4IDUyxGBPNI02JPH641ifvfPfQpBklN6fmKsJOgQhxNiAppHjHipd
	 awgwiO9PT/FrnXrv0gilLwGj4pQcZkZHa1DlHUC/E4JtHjKQ5ztLhC9Tr/BL5DLzczxBQ
	 yHf2I1qJlqQKVB7VcBsOdhZlsIPOvh3VLZgmzK6V+QmXff5DaOkXKe1JQi9MW8BilQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="V/z5/DtN";
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F24606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 18:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=V/z5/DtN
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id d1udxkAiRV16IdALVxgLky; Mon, 14 Dec 2026 18:00:22 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dALTxY2HiqJ31dALUx3mlM; Mon, 14 Dec 2026 18:00:20 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b202eb5
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=IpJZQVW2AAAA:8 a=cSAr89xWK6P6ZLBlDc4A:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=IawgGOuG5U0WyFbmm1f5:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=bg9eYc4JxRMIKVG0csVQR/3kcztU7sStE0FEYOXH4MQ=; b=V/z5/DtNBb5B
	E3aFeOzkNhgiiswywFY4ePII2TQrsmO6uij6OqOPurjT2J5SMWu6RE7I/EOYwB86w70iMPMQhixSU
	dxYWf04tLV3b8ZBkCV5MnrzEOl/F9ItRJFuvW2JzkncYcKo8aMr0aFj0AfFFBUm+R0t/kmOpOjgOD
	1AsPpDJoutNHt+0yBZhg+5+0iHxcVPe1nPv4ZouCtykwf8r/UiucvG9dfFJTUCJZwSkjjyhPMtkSg
	opBdjPtbx2nUvTbAOivByfNTTDCsd1d6JssYh0hwyVL4+2IRhG2v9gqLdyENKFHQx+g7iC5AOb5Rh
	sVBcOSvdSTvq90VRYk//mw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:49216)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdALT-000000032O1-1yWB;
	Mon, 14 Dec 2026 23:30:19 +0530
Message-ID: <fcf627d6-1b10-47a0-a437-4fde46d4577e@roeck-us.net>
Date: Mon, 14 Dec 2026 10:00:18 -0800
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
Subject: Re: [PATCH 09/10] hwmon: (pmbus/lm25066) Export LM5066Hx config and
 actions to debugfs
To: sashiko-reviews@lists.linux.dev, "Julien Panis (TI)" <jpanis@baylibre.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <20261214-lm5066h-support-v1-9-d8d49ec150d3@baylibre.com>
 <sashiko-outbox-268780@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-268780@kernel.org>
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
X-Exim-ID: 1xdALT-000000032O1-1yWB
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:49216
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOSIknIGzRVysh7JkZxf+2QS/cXmG8/yJyvxOImqIicSjgSLJGbhXNgcLzqGYnFubWSOKJ8JaCar7RRZzdXSkuQAYiMUVcN2HshdWOpDde48Tfc7yyaP
 g5p7K4lydWN/iz2Ut3Xo0UhLpTekLij0VyrYE+MuLzPA8KNVwdrhCt5hqTKMSZd/9tF1G9IaAZaMYPal4DCOI9k8N7DCXGAfAJIiPcjUNxTQxesFKxQKmweN

On 12/14/26 06:53, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] hwmon: pmbus: stale coefficients and limit cache after
>    lm5066h debugfs writes
> - [Medium] hwmon: pmbus: writable pmbus_addr debugfs file mutates slave
>    address
> --
> 
> commit 717936bddfc50ce3872c5a59959becf7b1ba0f92
> Author: Julien Panis (TI) <jpanis@baylibre.com>
> 
> hwmon: (pmbus/lm25066) Export LM5066Hx config and actions to debugfs
> 
> This commit exports LM5066Hx manufacturer-specific configuration
> registers, send-byte action commands, and black box block reads through
> debugfs.
> 
>> diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
>> index 1100d30fdcea0..59bcc9b4f2561 100644
>> --- a/drivers/hwmon/pmbus/lm25066.c
>> +++ b/drivers/hwmon/pmbus/lm25066.c
> 
> [ ... ]
> 
>> +static int lm5066h_debugfs_set_byte(void *data, u64 val)
>> +{
>> +	struct lm5066h_debugfs_entry *entry = data;
>> +
>> +	if (val > U8_MAX)
>> +		return -EINVAL;
>> +
>> +	guard(pmbus_lock)(entry->client);
>> +
>> +	return pmbus_write_byte_data(entry->client, 0, entry->reg, val);
>> +}
> 
> [ ... ]
> 
>> +/* Writing any value to an action attribute executes the command */
>> +static int lm5066h_debugfs_exec(void *data, u64 val)
>> +{
>> +	struct lm5066h_debugfs_entry *entry = data;
>> +
>> +	guard(pmbus_lock)(entry->client);
>> +
>> +	return pmbus_write_byte(entry->client, 0, entry->reg);
>> +}
> 
> [Severity: Medium]
> Can writing device_setup1, device_setup2, or adc_config_2, or triggering
> restore_factory_defaults or restore_user_all, leave the driver's scaling
> coefficients and limit cache out of sync with the chip?
> 
> lm5066h_setup() computes the shunt-scaled direct-format current and power
> coefficients in data->info once at probe time from those three registers.
> Changing them via debugfs without refreshing data->info mis-scales hwmon
> current and power reads by up to 10x and writes wrong limit thresholds.
> 
> In addition, restore_factory_defaults and restore_user_all do not call
> pmbus_clear_cache(), so pmbus_core keeps returning stale cached limit
> values until they are rewritten.
> 
> [ ... ]
> 
>> +	LM5066H_DEBUGFS_RW_BYTE("pmbus_addr", LM5066H_PMBUS_ADDR),
> 
> [Severity: Medium]
> Should pmbus_addr be read-only (LM5066H_DEBUGFS_RO_BYTE) instead of
> writable?
> 
> Writing to LM5066H_PMBUS_ADDR changes the chip's target address without
> updating client->addr or coordinating with i2c-core, which breaks
> subsequent driver transfers to the stale address and can collide with
> another device on the bus.
> 
I don't see the value of this attribute in the first place. The device
I2C address seems obvious.

Guenter

