Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214276;
	b=gt06YtmWFy39o9IlHNMVRr7Z1JJVNeq31cEaWPhd0RY09YhEB1NIcTDkv5Vp7RBXzD43
	 EVrNWg1sXNZLxWLgLbmz1FyvJUyeOckq+TXbezfz1gDoTEh8FXvYGp2UT+eX3+wLS2aMP
	 lxinHkkVdZvafZjYqchIA5PoI7doIpsHgQ2oGQL+Guovad5yIVNpYZyb4cviO2Zn8ja/N
	 KYVlEdifUA4K7B+27yIFO8qm2pq3zqqXxHXFj+OQC/ZEhnEC7wRsyqrA7h0QH4MqfPF1M
	 ojfmaQmRN5wcJRQl2hwDBKxBSKhRHk1mxeCLwtTyPvHYruKvYGH5709ZrjgReJe31lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214276;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=1w/9aOaYaDtTu52MEVnAhkla4SgQGT6UOBPvOcLOkxI=;
	b=dOZHCNqP1xiz7DS1ZnAImcZcaSUGI70lIaoGdOuHZCI2VJ35yudjWIxwq/NhTa7boSBX
	 Ug1om+mwXRd4o2MTWTHZL+cw1aJcGdPsRBo806tC8sx7M86cMW6blC8BxKWxo/T9blxFB
	 cRWS77boomS9tQ1ly7OOon2uJ56jNM2hP11aA4SB4FJan2MfkFb2ykEw4ssOQZgtDkqin
	 xRjfPkD0QS/8PJYwn0Ep9jO0fwYz00Rvjwt/6e/bQOTmSHLzpJIreM3Spn55km9arSanx
	 gHfzqtZhN7q3giem0IHpqW3Bsg3v5UGaLbNlkU/WMwNlnZAmWN6D7l6M0Q3ouAZBRJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=WvF9PNXQ;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5942D606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 02:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5942D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=WvF9PNXQ
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id cgcMxzWaJAR1icvWwxJLXa; Mon, 14 Dec 2026 02:11:10 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cvWvxXBZkI1BWcvWvx36QO; Mon, 14 Dec 2026 02:11:09 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b1f503d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=zBXnedQOBoyczvAG1GkA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=1w/9aOaYaDtTu52MEVnAhkla4SgQGT6UOBPvOcLOkxI=; b=WvF9PNXQvKL5
	3TO+EqOo5DJ/yKpjXTuGiTTE3XdtPMICaSxdWDny2XjBwvHq62wr/BnBHps98uOc1isJvAxM60h2Y
	MB3nScioId5mzxLGdEX/WIRFoxXcc0v3gtW9Ll3R7rQd9igenycusAOpyI/PQVfIco4Do5mlCc/Uf
	ZuwB2z+5tu1ZAXVKGIX/qrTOe65Xj4VvPmmoIvnSlbIODgEqKe1wV6hdg1d2gKranAPJYSSR22qz/
	Rsq2p2ZLiyyTT5h5uDimn67Nc9PoybYCzm+oHKGl9dwt2/RlQRfjO5HWiSiCFkhFK80gRAk10UjGo
	MHgCBsy0D4SNUxKuOzM2zA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51562)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcvWv-00000003vd9-03ih;
	Mon, 14 Dec 2026 07:41:09 +0530
Message-ID: <8c97e2d3-b4a6-4196-82d5-14964f73d515@roeck-us.net>
Date: Sun, 13 Dec 2026 18:11:07 -0800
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
Subject: Re: [PATCH 0/7] hwmon: use pm_ptr(), pm_sleep_ptr(), and
 DEFINE_SIMPLE_DEV_PM_OPS
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>,
 sashiko-bot@kernel.org
Cc: linux-hwmon@vger.kernel.org, sashiko-reviews@lists.linux.dev
References: <sashiko-outbox-267551@kernel.org>
 <SN1PR12MB25288EA6D0BFE454BDACB4D0A5502@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <SN1PR12MB25288EA6D0BFE454BDACB4D0A5502@SN1PR12MB2528.namprd12.prod.outlook.com>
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
X-Exim-ID: 1xcvWv-00000003vd9-03ih
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:51562
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGdwuYy+hRE3I4qMgy9kZm3bIAILHMKYLrDOIVryfhVZpIiWt2Gbx46KmJYs8UdjdeCDRTgR2vas4Rq010YjIFFkkHmAM+6bhdlW1IiObYjrpG2wHH9z
 hEt2/OfgOxEguf0r0bxQKYAbF75Y7wUdn8zn20IhU+qIjeY82xkFC8dP37vt2cGnmt+Y/9u/ivizhqfyL7OPa2U3X4qUTf1b4CX1aLR8xRiYY7e8YZQukEZ2

On 12/13/26 17:23, Victor Chernyakin wrote:
>> Sashiko has finished reviewing this 7-patch series:
>>
>> - Patches 1, 3-5, and 7: no issues found.
>> - Patch 2 ("hwmon: jc42: use pm_sleep_ptr() and DEFINE_SIMPLE_DE..."): 1
>>    potential issue (1 Low)
>> - Patch 6 ("hwmon: w83627hf: use pm_sleep_ptr() and DEFINE_SIMPL..."): 1
>>    potential issue (1 Low)
>>
>>
>> [Severity: Low]
>> Should the commit message mention that DEFINE_SIMPLE_DEV_PM_OPS() also
>> enables the hibernation callbacks?
>>
>> Previously jc42_dev_pm_ops only set .suspend and .resume, leaving
>> hibernation as a no-op.  DEFINE_SIMPLE_DEV_PM_OPS() also wires .freeze,
>> .poweroff, .thaw, and .restore, so hibernation will now shut down the
>> sensor and run regcache_sync() on thaw and restore.
>>
>> [Severity: Low]
>> Is enabling the hibernation callbacks here intentional?
>>
>> Before this patch, w83627hf_dev_pm_ops only set .suspend and .resume
>> under CONFIG_PM.  DEFINE_SIMPLE_DEV_PM_OPS() also populates .freeze,
>> .thaw, .poweroff, and .restore, and pm_sleep_ptr() changes the gating
>> from CONFIG_PM to CONFIG_PM_SLEEP.
>>
>> The commit message presents this strictly as an #ifdef cleanup for
>> CONFIG_PM=n.  If wiring up hibernation support is intended, the commit
>> message should mention it; otherwise only .suspend and .resume should
>> remain populated.
> 
> I mentioned that using DEFINE_SIMPLE_DEV_PM_OPS is a functional change
> in the cover letter, but yeah, I suppose I should've put it in the
> individual commit descriptions too. Does this warrant a resend?

No.

Guenter

