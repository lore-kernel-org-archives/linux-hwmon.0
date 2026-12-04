Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402615;
	b=qxJbfH6gWXhDRT/eQh3DF6+HUUCfSIemL32G2z4nTgMogEjX/n9TA6f+3bxOtMlvJMUu
	 DjW9I4boISnoYjkjvtxbNsI39YHQUPrAY6xSKpm75lLxCxspbMFjLI9xmdLuZyBfvdkYV
	 67XlpqlfTTUBb855ZixWVpVfqJrBvI+rvJcnaTKHUlTPyZ/agmJV7WgARa6eK6UFpHZTd
	 jiDOX/HFahIxy2n+iIQa2TB7ZRsIba6U1bpeNqolxKKOHNMX2jkEf/8exzjmTYO7Bztxl
	 qBvsW0Wh3uuk9y8FBSaqPUSiXDonsOzYSqttxYoH2FNo4l+r5QK9caDGwgmPh4HmprQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TfMmPreTA+j1EKwPS+NLmQxmKnXcp5BYk0YsegKiFqQ=;
	b=dvgJ2GLBCAXLwBoAW2FOyh6BNfdAhUopqO36SSJngP1ngQvKmERdqyPeClxU5d4UsN25
	 1jkXC80QnXRS/gkfg4v2R4ZL3DNHmsEE30x6RT3iL8M8OQ8ZV17saImgZiOJ/EI7YM6PH
	 9NavMwTQHl3PJZrYJ0zVug2g0IDbCYL9O1qXpQ0FZXN+ybESx8BTED55ZQhuWtShs8vTi
	 IN6HAu2Be4hCtp8dV8BQyudklSbKHpNSBIGLJawEdmU8dzISv2z67pZGSi1dhQcUFnAhD
	 XJp67COlrAFHtk7otqMBxJz1AtwsZpAfqovzdIkCAR5xnn9qCnFj0EkZBc8IkWst6QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MeW7VHTn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1428A606A322
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 16:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1428A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MeW7VHTn
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-716d85c01f6so245946eaf.0
        for <linux-hwmon@vger.kernel.org>; Fri, 04 Dec 2026 08:43:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402614; cv=none;
        d=google.com; s=arc-20260327;
        b=TMS9AGw1I3ZDjS8NdoDaMgWLWClunoMEoOvcWB1w3dpsZeIU45pGe9TvnVTNfXeJLU
         kssi6S4dpBEknsRrjVs5CRGD+hBeAcr6fVpy+jwzDtvhzvI//yZnMad7PREe+vj4XnOV
         S8OswcgGNVSYZPNSi2jXwiGtCXkRq2EasOzWQOprEzDoWHp2h/jlGoIvKjMjh4VMklZw
         sQH35nTNtyjnKGNbtYRi69cjLILXujag5p6uYfHzBFaNtZxUjl352ekeGshUz5IyqPqb
         sn+vK84DTmWIGD4M7ruriWz+oa0v+KqUZ+9cy8Ze+XVw9hhQ92Q1SPHcp5a8k1PJbibs
         Iveg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TfMmPreTA+j1EKwPS+NLmQxmKnXcp5BYk0YsegKiFqQ=;
        fh=KU2CqttxhD3Ia1eD3+EmHSnHPzgYhc+Tt/k4W5E1p94=;
        b=HYDKkIbh4vrwhXMxhDswhV380xDaAa8tqnEkk50ySES9vZSlC0fLRuLrICzLflij3O
         LhH2PIuacW/lEyyaBSFsOgJxxZfYQPDCp3h3eZ3OiarQoFnsVwtLysdlrOdKf3jtkjHC
         ehSQJ25YIvlJID1VVA67nalyfeOs6eEDCCxN5ga67cO4c4WFLdeh3kxE2i+pNKk1AETt
         U33v54trG/Z+Ofk6u27O5dh3zATktgYZCTsSMYGU2bsV2dfZBZ32tiHd5O677/xKu61y
         vFTfMHlbjv/lCD5T864dNqavxNFmBA/IpH2Y41VhKlEgEgBj5OtWBwMzSnzSeeuI0x5j
         r8CA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402614; x=1797007414; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TfMmPreTA+j1EKwPS+NLmQxmKnXcp5BYk0YsegKiFqQ=;
        b=MeW7VHTnNvPcDVKWzI+DEun32WauftUlPaIAkdrKl9lNUHWnp737onpYgCEQtyBdrZ
         dCnmK8aviHm/mYdSm1kgs0zGOuu41IkHJGWUwBvEVkSvud3LhbbhugJVPHLtncpVLT9R
         BuANSsPb0pkP1GcWq+dW3SZVuw/f3osu5YvUA0xdIeGcxDZ1hE2jeo9egAMHEI0gvEmJ
         R9zkLpszkcgf0POi8pdxwUkJyrpoShZBIJQbQs+n7MlxljrtJmtzyIuy1cjeX71keK8I
         DQEL770BKM8Je5HuyxtEbYlnbYb8oZCYc6ZMvc2ostzvvgqjBVTKDb92Uu4YmXuR0L4s
         u/Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402614; x=1797007414;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TfMmPreTA+j1EKwPS+NLmQxmKnXcp5BYk0YsegKiFqQ=;
        b=VrNNoMqnlWVr3KbipTFrDjo7Lhn++p+mFOaK3ozw1GC0CI7dIZtvivv/Vk9hdo+tCS
         Wj6b3b6Z/2SNoB9vuYT6iqZC5v63S29tb7i74moD7Tb+fbbSV+hyzeuhvbdcoJRfqb+Y
         7wtRDd2psZrDxQO0sBRQEbrPRenf3kNujOve8dQHZe7NHsA/BBfMG9pQwepIOqmXHNuu
         k/rFTe8h7trO7VPx8Wg9lAzsZYOjG4ovcs4N9RVUJhBJL0KmNoAMNNwWBK7QqTrPQV/Q
         MBPCAcOFMyamaGqgH5C8jFgED4fKt/zFNt6MXh9XKA0MpHPyh7IiVuUAJ4Auc+I3vXVv
         5FQw==
X-Forwarded-Encrypted: i=1; AL+hErHDDg68E1ExZ3dg+igaMeLjdYB6+ismWwGnpa3ZyLPs5acBQsHrswnOTWEHVGMhPNDp/ci7rIDADqK0iw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/xFz3eVuFo/5ZTqnWKIxuKGrmnHWRnkSDrW2R5QeLpgGj6jtl2
	ovg5XxpeLATelbkyVfiEgh3ctCmLZMHiGmW7mZjhBBwaE/U35gBdO13N2OvkfDMS8XDxLPsfmD5
	cysdu3nXHUX/A4yT6ej1rJ8vKrhwcKik=
X-Gm-Gg: AZFdTZdS7qpMtEoYH/rf+FcwdzQ1Rj9D975sMnKWWMfmmHY5Num2PkMPPT4WXuZmRHN
	mr3HhFB7J5skP0cRw3Duiqxwrxe6uL+eVYpDuDSKq940WhLa8R6dbM53exJd1oOWxMVGbQSwga6
	iMF75pIgW5oXEXpwKl/J9QLZlXq4QQTmJkArbWh9r9MxI4+g9jz+YgklRX2gi1a4mmIW6SIwUya
	AjEymlxBka2/fAeLOjpPfOIV7M3wpGNDLGexU4MwuCbmmkruxgueafQda4ir/OL7ZtnWgjywCGF
	LMCVexEpD1ivGDfLl0J+gvYfy68nVxiLHYeDGhVhTPuQmnxcY3ojS697uXtNl0ePNM7rs8rDS1g
	yDlXJyfGOmuApiI+qen7zbNnnP/V0pvJNXX5IDeyD6fetFY20FEOo7cu0y/H0pJ/4iwdcKm+jns
	ToqU6zGodKw3XfF6tEA6/EEpp3LH0=
X-Received: by 2002:a05:6820:821:b0:716:f300:6482 with SMTP id
 006d021491bc7-71bf204ddd4mr2215788eaf.34.1796402613699; Fri, 04 Dec 2026
 08:43:33 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com>
 <20261204155342.59512-1-asafbertizlioglu@gmail.com> <179640028245.321593.15348754128136494597.b4-reply@b4>
 <20261204163014.194618-1-asafbertizlioglu@gmail.com>
In-Reply-To: <20261204163014.194618-1-asafbertizlioglu@gmail.com>
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 5 Dec 2026 03:43:22 +1100
X-Gm-Features: Aa3M54po9k_-QNuUKCe80ODE-HZa-_rsyvZwmnzN7WUcaPWcN8hFk66XRczOQZA
Message-ID: <CANOyQmHu1gRCNsHN_Z5y_AKc6FTyx0kCz_C=oin3x90uqBxRvA@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (coretemp) Fix missing sensors with uneven core counts
To: =?UTF-8?Q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
Cc: linux@roeck-us.net, linux-hwmon@vger.kernel.org, 
	bakshansky.lists@gmail.com, sashiko-reviews@lists.linux.dev, 
	sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks Asaf :)
