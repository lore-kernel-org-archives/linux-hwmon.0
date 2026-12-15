Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345587;
	b=uomt6/mGGIgttIikeN803azTkubhA35tPV2NLTp6B7FUxdYj+gUJ7OU0LXS0eR8gFGBl
	 Q+TLm9FiiwNJgjjZ+5mXpVLOR6gUQjADEl1h1fhWEREIg9bfQrDWwmaBBNi5YbXKibZPT
	 tSi5MeLyKWpyuyY8VtJsIT1mOXfiGeISn6YpkI9AzfT9Aw4zEy3q4t2BHI794uWFHQPfJ
	 YuGvMCRPcMCqS0wGcAzzigE4j947X3ceuuGJw5NeXNmMzo1uxYnyVbKO37WgMxKRaVHrw
	 I3vtms6nuupBaCJO3ax7oX2LU7RD/PFj6EhZG/dbtMyR+JKFTiSt2dJ/z8aLwbz3+dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DU4BQobLkaVdxpN30QBUdJjrw++NVSh/JaJ5VcnX8s0=;
	b=l5r7C3fK6iyjIPcU9LSs0gJ6jWQlrnQE1ZDoJjpXRjcArmlEXZ4YCZWt0AEfZiNAD68S
	 K1qtQHeMBBPdDILKmpgiIbVEyBLEdRqsBAoupZiF3kVFsUFb98GxCtADLIElKwj4Mw5RE
	 Rw68VZlQx/X5cIwOikWw9BzQHVWNHk/0duIK7q1FOULDydACisd+p8VTGxR+2F3MEoiQw
	 STTjsRmvHxUiwjWJmdU76tTQg+ecWuwU6y4AfLKjR5JJb50hy64Qb++dgTEBrMnWKBTZ2
	 zO0HzBKP/g/mjPoNt9HusrCbOkWDKdrGp/ZoPwZB+MIazP8GQ3roAqu7fbL+Eb/nqvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BrCUlD1w;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9C0606A33E
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 14:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A9C0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BrCUlD1w
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c84abcb549so708641f8f.1
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 06:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797345584; x=1797950384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DU4BQobLkaVdxpN30QBUdJjrw++NVSh/JaJ5VcnX8s0=;
        b=BrCUlD1wV61WEh54DpH4s/ujp5+vj/NqEx6NmHu2BbpUSNLLYfQNyv/JoNK2JUFPch
         4/P0/FC4b6T63c2ed3pjAlo0HUHYMQQVORaCR+y5YweQgDkRBdaxfzyaUF+9a6EMFFug
         Souu30Flc20NieWXhFboVvNJmMWdonz3UCRl2d6o9nygadu1bbL/DhZVZkzu5AQaR4oo
         KiKrHuIkLOMMcUj68+lNGk8J0wbRnWAwfmz3fSpDJo/Y/YIrd+6HpK0V5UjRbSUXb3na
         AH8K7cSbkK5Q60isGN1f3EUiCaEv+XR7GNTJzcX9nN+JKMK2NRDw4wkju38bKi+6/bsq
         i4ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345584; x=1797950384;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DU4BQobLkaVdxpN30QBUdJjrw++NVSh/JaJ5VcnX8s0=;
        b=e0ff7Zl/XfWrlzQ13i6+V2pd2+vC7Az9wXFYzhdC611IWZ7DvjIyb8KJZx3KkibyWO
         mzWsjYmJI0zLSxxbNeaoT824rwyfReXcEJPhr123V8tsvoXZM4SitVmTWr1dgI1Ykux5
         t2JfsiWHWqPJK9LZQXcI+UUk1UKMDTqA2YlTmiw0Q6xB4biztWm8J1Hf2v7LE5rnX5qK
         OmiHmzv0ZIr5r1cX6SqGirCTM5HRapg74S2BUE8luQA0qWhyzxnNcA8us/cT2T3u7+h1
         bqf8aJeWtqu7efskjkRjiL3Cbizim+BL+SwzNJjgp/yaYIOacBasyMMFfMlPg6ibRWbz
         tV0Q==
X-Gm-Message-State: AB4q+uFfr3qBHcIZp1tEK6oxodF40qyvt9e9XKZL9/1M274kP0c09Umv
	EgziyF8yTBAgkqzPfy+9FdlqHbh6TAudSJXj/OO/YQ8S5PfL7HDYTJ30NqEbDM8sVQg=
X-Gm-Gg: AZFdTZfub/Mu9/dWhduVi/joJoVv8hetkLJfXQ4nVfQUFgkbdy2i2EVhYxc9UsiVdla
	RcZtPYneaS8F5l7cxvoLmoDswnCuoBTbLoU3mTuyI3wPALIBNz50lE1QkYA/lTAyQ9QSWE+cHD3
	zqyMlRHaWl0PT68wztaYbASF6s4B9BEUUfh6kLYJW9WeC/TEL4gPdmfARTXlZ8ZLzrvTKOuSzxC
	Nle+vpQSChlf8/0KAWjE4ESpVsCHaZKOYhU+m7A9phFRQ2azXt6QoOQNnHbVGfIs+AAnsMuAACu
	0NLsiMhUKneDSuV4hR6a0d160a7g4+T2gGqE7BAvm3KR11BzarDkoZLT/ZRiWXhtBtX+pQX63Yx
	hsgAOsaIZ0uUy/HH8c1StlSNlxbr3J1tIJSGkOhqViWosGFgR52nOlDe75NaU2mwqyguu9SaUm9
	i96AG1L81hYLwux7zh4StpiOhtCyy4kpcLgcsBF1YxEKje2krxClO9OlmkQpUkBj0czrPSHbhi5
	CuagiFeHF5CGcXT6w/ixMfJy5VFYfdCX7fBeO7bgJXgkMyHmuie0Lhe803xQ/WQMO+x26JIiqo3
	RXYTz8GfiVLx9TfzLuFsrmMkY6jSB1uNjbQKFXp2srLCnat+stsxbTKcVS+VQhzS5RP/Q26pZ6w
	K8eJTAg5lqA4MRH9sy+wILOa4Qf16L/xGO6jrDHwNe82czj9kAyw4gtzO/sQ2u2CHbfxxiZ14pY
	aK+qbOpDSF
X-Received: by 2002:a05:6000:5c1:b0:490:9fe2:6a39 with SMTP id ffacd0b85a97d-4e923ed9738mr4266193f8f.20.1797345584537;
        Tue, 15 Dec 2026 06:39:44 -0800 (PST)
Received: from ?IPV6:2a02:842a:aa82:f701:d0cf:8b55:c45a:2d6c? (2a02-842a-aa82-f701-d0cf-8b55-c45a-2d6c.rev.sfr.net. [2a02:842a:aa82:f701:d0cf:8b55:c45a:2d6c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5807sm4229921f8f.22.2026.12.15.06.39.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:39:44 -0800 (PST)
Message-ID: <86e9c473-a8a2-4c39-9ce0-ac92d880ca72@baylibre.com>
Date: Tue, 15 Dec 2026 15:39:43 +0100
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
Subject: Re: [PATCH 00/10] LM5066Hx hotswap controller support
To: Guenter Roeck <linux@roeck-us.net>, sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <sashiko-outbox-268783@kernel.org>
 <4c6ca573-eb15-4563-9947-560f9b872548@roeck-us.net>
Content-Language: en-US
From: Julien Panis <jpanis@baylibre.com>
In-Reply-To: <4c6ca573-eb15-4563-9947-560f9b872548@roeck-us.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/26 19:12, Guenter Roeck wrote:
> On 12/14/26 06:54, sashiko-bot@kernel.org wrote:
>> Sashiko has finished reviewing this 10-patch series:
>>
>> - Patches 1, 4, 6, and 8: no issues found.
>> - Patch 2 ("hwmon: (pmbus/lm25066) Do not scale telemetry with a..."): 2
>>    potential issues (2 Low)
>> - Patch 3 ("hwmon: (pmbus/lm25066) Fix VAUX to VIN telemetry con..."): 1
>>    potential issue (1 Medium)
>> - Patch 5 ("dt-bindings: hwmon: ti,lm25066: Add LM5066H1 and LM5..."): 1
>>    potential issue (1 Low)
>> - Patch 7 ("hwmon: (pmbus/lm25066) Add support for LM5066H1 and..."): 5
>>    potential issues (3 Medium, 2 Low)
>> - Patch 9 ("hwmon: (pmbus/lm25066) Export LM5066Hx config and ac..."): 2
>>    potential issues (2 Medium)
>> - Patch 10 ("docs: hwmon: lm25066: Document the LM5066H1 and LM50..."):
>>    1 potential issue (1 Low)
>>
>> Detailed reviews have been sent as separate replies to patches 2, 3, 5,
>> 7, 9, and 10.
>>
> Please address those issues.
>
> Thanks,
> Guenter

Will do.
All questions/suggestions without answer can be considered as already
accepted and will be implemented in v2.
I am going to send answers for some of these questions.

Thanks.

Julien

