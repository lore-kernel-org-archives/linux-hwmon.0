Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648884;
	b=gbVvTVomMosziOhs6f57YCee8bC4vTS06Vf8NGlONOsXUxA9GIAOAF9M7eU2+mLk23vH
	 YnR6KLXMp+IJHFKztz5VLLLyQkJlAFhkKVdeB3BRXuRkTAhjc3got9bAdOnNwJfKZdUEX
	 qHFP8vnM9NoXkID+wzXyeir61fXYLCHiDLsWOzDQw9ppDXJVvfhjE8We+9Jzq60axenMk
	 Hvi8Wo5/T3ZBCrGmLFi+mkPTqTOb+qV60YAxlcQD9Df0lGmukGBiLddoLHuvNxmpkrwfF
	 oOvvYHLofgUBlh5b+9YoT4AO3BunAyU8e0sgpFjwmzPZ+6rtJw3qhcHTgpCb3hDg3Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=RnqagAzUnPzcCazLWB1hpeWuBMizqSMYtO/jJSVxMLk=;
	b=ntQjFHpJbGu+610Xkqy6NkQyiAjShdT4eEPqkD3JeW84WRwJD9sPySf17E5/2nJNSbi5
	 HJS4cEaIzvHw2o3gLcUNFcImGNT2KFva0BZ01VC2mSOy+I523pLp+vI/VgYNUF3NeYUGL
	 KtNuimIHRW+MwOgwXC/WcpNX5xLFLE3YpuRuvq6tkTv31Vxt8asgdxBFY+ldWb+4zBXpw
	 BTEfW/sodikB3WkDaXfXxT/zYgqNry+007yNJp4dcfXPpHhP89Ho7dG26PeBe6y0piguM
	 dHevRlu6EirP3R+zAf15l8bUJi3OLajA3QutDWXiFGheYPtzAhWFXew+7+WMy2pE/2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIlwHuXr;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83470606A32D
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 02:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83470606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIlwHuXr
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso742479a91.1
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 18:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648884; x=1798253684; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RnqagAzUnPzcCazLWB1hpeWuBMizqSMYtO/jJSVxMLk=;
        b=lIlwHuXr/vqJ/wpWyetc/3Kdha7gyDYzAD1lT4S5x4faDTqI4FlQQMpXqYH8kLKFib
         +/wVQA4nVtk7kIrU4ECzpqHhG+OSTYpx0Zry4zj6sQpYWAfejDfBpZcblRGCjrW0eHXk
         SEbDOCNG9P3TX/1T6vB80k2tWNzBPy0FuzACFjxPLXDUKa4cspZzl5MYNIl54GBi0RpP
         Teqaf0MRWfHYTCfzAMOLDidviUZH1bWLpMd97fbDJWkFt3nkJYlTBpwNojSFncVMflkk
         SVBY55SfpPQOKegqCNYdJJqXDGgL7cp0lq/3USF0Exje29LxdwtNYXdsaa/5UTlKMd2Y
         QPmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648884; x=1798253684;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RnqagAzUnPzcCazLWB1hpeWuBMizqSMYtO/jJSVxMLk=;
        b=HnjuFlDcaY5V+mJEqP6pDqIfoPN/QYO10gUBZdpozcir7Tbff2384py8fUdfzO8ucS
         zKV/aGoCPjzdkOEs/s4gqw11pMCwyBHvsY5CycDvF4J9s+dlFlwgDqTmqbXh0XZEdxQF
         jj9NLTykPl0YXZJLJGns/1K/5LIiJOJ884MOVABWCwLHbWE2/Pb0f0jPHeMFvVEcRNS8
         OW82AAizUtqjSSyucufElSU6hG8bxcVqsFrPg2vsFKbDk7vW9ipu3UMygBcNluTNZBWK
         sN32lGDZexU35mR/OwDd/K6KTeehB58dI6C8bb3ZmzK2kN4Daqoan5ZTikNP+8UbKicz
         Y4Iw==
X-Forwarded-Encrypted: i=1; AL+hErESGYoe7NLPCak+KjGN7hCzntwLHSy3OnWmrRYaCPK87b4yCphwRAd5Uh5bVHRYWyTLq3RQ6Ifclg/Jfg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHoqxtn1jcW4+yCIdgYcIZ63ECH8WLuQAHCl82rRsOjPzl1etdC
	1GnXSjhKBTy9fb466ugTkhj2NN5NAKmCaU29gKbqYny6p1dgGSyehSV1FoB5DJg/P6/oeg==
X-Gm-Gg: AZFdTZdcQJVcPWCPw06MIqXVdBGNlUy+dRKFrt1lPA5bhX8RJ5aV0jDayZkZjKFoqRZ
	JmkceiGIR7NTsqTnoZxofz4i1wsX2z+By5roCduqsEIbuyN9O/1o8oRFy0d9ar9CNXOTqUPW8dP
	rCNvsfblFfXsTEFFAJupPv+A13DkkvrUDdHBte5L4ZNQG7scDy4MhMUHtxwm7s18VBKBSH5xd30
	9x7+TXGHBfnIiYI/u9F2hFTG48XHGNx80dQyyDNpoprthj0FGbt7tRvDt21yu8NDZJ1rRzAh0D1
	nPYPvJxsg4xWum849KyhQNlqzwl7Q1Kkj4i0cUGbsyljhV9X2yfzGbqQj7taXJw/GDGXt3PXEmM
	ZH+jXTMhG3JB+fjBwYiwkr9/5awQuEkDhiX226GOzbKcos2g6TiczDPBG9zixkm5kyTpYCkRIb0
	dUcYi69IwgMH001JK6qct/mhc/WgdD/d3D5AtlL5dShUUWW3xeo6EPbtrRfxQeUmTYqZgh2fJ/H
	LV6zykGUXePffyl+zmTFi3ntfeQSAqgXlq0EAuWCai+7uX6f9Db+Q5j90JAUp0mXvtcWZS75kUt
	8prXUCsKarrLBmk67q2/p520BXCe6FIyymk2hdVkO4n8quJwCkc8GgxvVIbdC+fK1DNP5yZFXnt
	GNg8rSzIRNYFnPwWcdbFeGvDOTUjnEpu3xCM5Y5cGcrMQK2R4O24R5EzmPWvHXsLcujUu880NjF
	OS56EdKXfezDF4aW7ykQ==
X-Received: by 2002:a17:90a:e7c5:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b9b41d9a83mr369471a91.54.1797648883597;
        Fri, 18 Dec 2026 18:54:43 -0800 (PST)
Received: from [192.168.50.20] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b09339fdsm680893a91.17.2026.12.18.18.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:54:43 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] MAINTAINERS: Add Ricardo Neri as coretemp maintainer
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 19 Dec 2026 13:52:24 +1100
Message-Id: <179764874402.1921380.3011896902956132561.b4-reply@b4>
To: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>, 
 Dave Hansen <dave.hansen@linux.intel.com>, linux-hwmon@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>, 
 ricardo.neri@intel.com
In-Reply-To: <20261218-ricardo-maintainer-v1-1-686f2ccbca49@linux.intel.com>
References: <20261218-ricardo-maintainer-v1-1-686f2ccbca49@linux.intel.com>
X-Mailer: b4 0.16.0

Hi Ricardo,

On Fri, 18 Dec 2026 17:29:44 -0800 Ricardo Neri wrote:

> Add me as a maintainer alongside Aveline Noir and Asaf Nuri
> Bertizlioğlu to share the review and testing of coretemp patches, in
> particular for new processors.

LGTM, happy to have you here :)

Acked-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
