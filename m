Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797894941;
	b=BB6UQjEd7EbkVnpkLK2SnmlrzMYqhRtpMXApG1ea42vZpYa0a1bSgU2Yhuf2w1WHGtiT
	 jym5xXphrt8HmWnNVwEsyRDNArHNltg7kjl+Tv64i23s5tCu3AmSYUpLMVj0DJANNH2dK
	 m0rzUfOPP4Zh6qFVtuX67HB9ewafbJFFYBjGBJAqPxTl9lnrN+Q6x9MtgVnv1hjYfW7OG
	 26xT/R63m5zi1wwLTRl7Hvi7xxWDDLA93YG/c/ndlj0yTbOxly/mszh0+wrYpLPIDXZDb
	 ByZJwbG1RS02jhwOGjwIuqGT/OvsqRnX74Lhsix1x4ppWfFpzDUSGgmZ7sc7eazOCgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894941;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=8y9EYupyf0ZXZ4OlOLb7myFnktm1usQUiQHCgeQpLUI=;
	b=kIC1nLWfzBV+zCzdDgQIkXbpU0Td4wuDvozs5GsPnrpqGBaes4lq+HbVEWWjySFiw9rp
	 uTIAoUQzxGPT7k/jDQABq4VCJcpDiNxV26J4PROAN+eWt+jSn6xaRf3PbGgEXXPTvYXTm
	 lo1BVkpwfNW/x026w4G8ydq86wCW87oulFhRZyKrbGWYzVJx0naX5JHDyExlS2Gxae99z
	 OBEfClyL1CXyniHit+fRY1kHZoIv84u8b8CoL2g4YJdkWaD+pwGrRu8f3ireNB3gDH7ZP
	 oWenkstaNdZNYhaWCQao4qIy/wdyPV+JF5dfZ8/jkYuSco8sST2NkCm4Kpqorm/0RAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=OMxPGkHn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
Received: from sender5-pp-f119.zoho.com (sender5-pp-f119.zoho.com [165.173.182.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D62606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 23:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=OMxPGkHn
ARC-Seal: i=1; a=rsa-sha256; t=1797894938; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Z10XngzxVn9Jnldqn764oaKh0lVGioLYo9CnsS8XCWKsqDJyLdBwgHs70fpMBHWJucwZhG24B3zKYdkrhr2xpD3EVWC0AI4fVfeQFv0Qkt4JsU5AjjcxcI5K7N4el80sFOJgBJkI3nb7qQA1DhWZ/en+oMMf3rr6gsuKA97Z1Z4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797894938; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=8y9EYupyf0ZXZ4OlOLb7myFnktm1usQUiQHCgeQpLUI=; 
	b=TBX4SETN5Z97cC6K5FwgdtshG6DbV573Foms+FAem93UPtECcuYbEoNKkAErQSLLzVe3RRCihjaxvXJauGAt66Q/hplYHH8355aptTDP+My9bWQN6T1LygOGahdN48ierJuj/IrybOiaKdwl7mJHd/BLeJkKvvIE/1+Q4bVQEQw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=OMxPGkHn10ifUjTF8wuwGT7UY+FdxwprlxUWKJ7pHO66kPBDgqlwX7ca76hS16w5UyNEYROOW+8gynX1HRV38RwFOsNWAaJDfUOs2Qv7yYPhMsAsuZzEmZgoLcZL1I+BeLoUR7wwy5z8JXpmf5DiihNVKCcbX9UIMR7n3Am8pVw=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=8y9EYupyf0ZXZ4OlOLb7myFnktm1usQUiQHCgeQpLUI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797894938207851.3607193568231;
	Mon, 21 Dec 2026 15:15:38 -0800 (PST)
Message-ID: <6e5168bd-6a23-46cd-ba28-7f7b6bf351c1@bmak.me>
Date: Mon, 21 Dec 2026 15:15:37 -0800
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
Subject: Re: [PATCH v2 9/9] hwmon: (it87) Restore limits and settings after
 resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
References: <20261221221542.12374-1-brian@bmak.me>
 <20261221221542.12374-10-brian@bmak.me> <sashiko-outbox-283427@kernel.org>
Content-Language: en-US
From: Brian Mak <brian@bmak.me>
In-Reply-To: <sashiko-outbox-283427@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

On 12/21/26 2:40 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] hwmon: it87_suspend() ignores ERR_PTR return from
>    it87_update_device()
> --
> 
> commit 5a8cb4b6e797570b2d20a6966756eddf670569fe
> Author: Brian Mak <brian@bmak.me>
> 
> hwmon: (it87) Restore limits and settings after resume
> 
> This commit refreshes cached register values before suspend and writes the
> voltage, fan, and temperature limits, temperature offsets, fan clock dividers,
> and beep settings back to the chip on resume.
> 
>> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
>> index 972ddebccbe1f..c1e3202317e79 100644
>> --- a/drivers/hwmon/it87.c
>> +++ b/drivers/hwmon/it87.c
> 
> [ ... ]
> 
>> +static int it87_suspend(struct device *dev)
>> +{
>> +	/* Update the settings to restore on resume, see it87_resume() */
>> +	it87_update_device(dev);
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Should it87_suspend() check the ERR_PTR return from it87_update_device()?
> 
> it87_update_device() returns ERR_PTR(-EBUSY) if it87_start_access() fails to
> acquire the ACPI global lock or Super-I/O access, leaving cached values
> unrefreshed and data->valid unchanged.
> 
> When data->valid is false (for example after set_temp() writes a temperature
> offset), it87_resume() silently skips it87_restore_settings(), leaving user
> limits and settings lost at their post-reset defaults.

I think this is fine. I'd rather not return out the error and abort 
suspend over this.

Thanks,
Brian
