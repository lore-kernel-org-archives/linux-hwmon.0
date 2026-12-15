Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330572;
	b=fpi50uMs6WrlIev+/aqLVALTyQKIXMw0oAsTDWbLEaWqMKOtfkOZ7hlfV9MhutgtFLXq
	 1Ymx6o9SiuOI1JlwHd3P6TYviDswpxy+2hHDpcbXXu56unhgdVXt6MzV8wcy/LOYCAR7C
	 LTiGs0nRIdI4gFFYj+cYSHyPfQNLrrCLHhhgMCGJjFgLFnZsjrKUqVPsQOF1AItW29Rh4
	 H4fMCDCCHKAEP0vvLgQvaLeVt4F6E0tQ0j9+b6fL1cFdJSyS9uXGb25jdcRwkVR+U+S0t
	 2LRGU7BlQp97w+9TGXsMRcfZg/CysvmSNlBZg1dGDRvkgUYbDJouupAd8mlGG5uZ+tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XNH335COaut2DmQYgIrHzh4FRZ9+t41nWtFyvmeO8yg=;
	b=QfHZGeO6XPF6kwNqyLNP97XbyOuR51iF9nMru+Jogct+8g5sBYFo636alwjPEskUXmeo
	 tuzliwPZUIWBK6DQppMRGgONS4npEu+2mg7rFkcj55d/dGc+QgH8Lbbj7T7UmWtdz4+eb
	 WaQqZYl9KHxXJqVy1RNol7Adj8QAGPXKBfah+/77KwZsUqWynkBU+Ejf3vvIeMehR6giL
	 K0qBe9hr+1kbyWuf9Mife/XE0xKYV2B1IWehHcZt6jdD6XL0/xHtMzKWviB/mwcOqKbJO
	 H+zMjIkD1sE7qbuhTZ56YA3wSVJyhl4Uho4OFXASRjM0LBmKHPZmFTgxPR5u3Q1UNOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lfFz1nXJ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024BB606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 10:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 024BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lfFz1nXJ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso4668965e9.0
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 02:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797330569; x=1797935369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XNH335COaut2DmQYgIrHzh4FRZ9+t41nWtFyvmeO8yg=;
        b=lfFz1nXJ7rRuluJZzm2ateJwAGOEK3/IXYupPaTNhJ5pggrpCJtVz6PD0ZQGae0FDM
         QJc88mM8HR3sF97w112uCQtdMqoxQAWTNY7TiRaY4j/56bVtoI8Nbzp5LOUab+whFMlQ
         TgCQMSlP44qcv7J96ejVFVcvUMjrQmFxj0e95Mpz+XJfeRAMEnkMUqhlcbxKEff+9QYD
         lVgHPCvQDzqaPdQG6FTbPokZUle0KegdaEITr6G+BZfv5ilKT2vzyT8SXD3zD6e+0KYJ
         eXzgUjjTy1G+bny/PxJ0mYZhUeNnlmlFPHIhb5TF4nEi76sbKUtn+b3vkpz2/GJGh+Wb
         coTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330569; x=1797935369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XNH335COaut2DmQYgIrHzh4FRZ9+t41nWtFyvmeO8yg=;
        b=xcCY/XmE1di7j4xqqcvVIaAYfKLNh2l9V2LDxJVPtB3dTmPiUNIpHmHZ8FMlmypCJ+
         ZK2Z6m8D0DwBh0hLWn9ZDKbKMlQ6zzb6M02FanoJWWDpySOtysqGFfzv8fhGCA5xiM1J
         3VA9xJAwg9KaRq7ro6MFjhiY6uPgMLnzJWKg9CyXkvpiNqixVcPd21qfkYRYeMd4vDQY
         2mVPzdspZV/Se5L5qYryKI/uEZEaGtaQjkdSwCuelzNKN1mPOTO40ziXDETu1SrvK7nx
         BHViTJy74nRX0VLtvui+KhrZttnIjjDQSzOeXsJyDkb8sVxvxrj4CQlcWAJ4+6Zul93X
         Vogg==
X-Gm-Message-State: APuU4Z82h0bg1I35FzZD/c3/ftXwVajShGBKxAtcWN4zr52qJVdTvKAy
	TM7w5NDGykI/cR7jfw1Nix36XVldtlfEW8c/lPIIMr2a5534BzxQR1rimIXpeWR2/oo=
X-Gm-Gg: AZFdTZdUB0jtumuHmAw/VVhJCHcNC99+iQy65Rbybv5N1F6V2wXELvtZ1hT0jgPeD47
	v3C5QmSu36zeJaJTXDbAMIjWR8vcjflePLc5kmqYc/pbMToMzwpEDc4iT9YDjeg2u1IVvnbWEuz
	ZG+ltkKZb727fqCuHFaFyieGrYpBswN54JsyTJLLYAkhkzKCl4IKX3W2mtgf7AHBbo2fTXDLKOv
	mJBIYuXpOaUq1SDXKdzE3pfslKUtKAUt2CATTu5YDpO7XvPvUfyrla6/GkJAhE+BvS5/WBYnj02
	y1vD9lkmW5CUPwqqxCbXuYjGPeET5aXNnYLR0dqDvQSz1DDa0zra2QEFlRmvrigh7dOteLQKg71
	QjnWKvYVXtqGE4XLd17JG9kdR0CQjHji/uv8RTO4eSr76gRV8vQ3TBZBb3v+M2Qt6TnPcFuIPES
	L/DV+/wkP4ory3Jt00sdakl67U0r+o3bpMWwYOcvd4uFJ0j+kkjwTC/cWpder58HDabFck91RIz
	Bk2zoS5RrTrIZznmpS9Al3TJBrha7/uEga2SeLNC+dj4RwxNxk+suEuuUx9a74sIwSM97uk8GK4
	SsK3fN/5CtYQozN7gsXssxT7dHFTg+KALSMNuHfkwUk774tMAZHul9quMcMLR+Cy29gyeLAXw4a
	J5HlytsHVno1e2cZ/rvqswvZI/dQ8u9pDeOehogRYVBDken3mAQXJnaQ/2GcZkqRUlpG5UaOQyP
	p+vvHQ1WvS
X-Received: by 2002:a05:600c:620e:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bd8c2ef6b1mr29102525e9.23.1797330569274;
        Tue, 15 Dec 2026 02:29:29 -0800 (PST)
Received: from ?IPV6:2a02:842a:aa82:f701:d0cf:8b55:c45a:2d6c? (2a02-842a-aa82-f701-d0cf-8b55-c45a-2d6c.rev.sfr.net. [2a02:842a:aa82:f701:d0cf:8b55:c45a:2d6c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm38629615e9.4.2026.12.15.02.29.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:29:28 -0800 (PST)
Message-ID: <d09728c0-1e92-4047-90a3-a9a61ed64dad@baylibre.com>
Date: Tue, 15 Dec 2026 11:29:26 +0100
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
To: Guenter Roeck <linux@roeck-us.net>, sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <20261214-lm5066h-support-v1-9-d8d49ec150d3@baylibre.com>
 <sashiko-outbox-268780@kernel.org>
 <fcf627d6-1b10-47a0-a437-4fde46d4577e@roeck-us.net>
Content-Language: en-US
From: Julien Panis <jpanis@baylibre.com>
In-Reply-To: <fcf627d6-1b10-47a0-a437-4fde46d4577e@roeck-us.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/26 19:00, Guenter Roeck wrote:
> On 12/14/26 06:53, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] hwmon: pmbus: stale coefficients and limit cache after
>>    lm5066h debugfs writes
>> - [Medium] hwmon: pmbus: writable pmbus_addr debugfs file mutates slave
>>    address
>> -- 
>>
>> commit 717936bddfc50ce3872c5a59959becf7b1ba0f92
>> Author: Julien Panis (TI) <jpanis@baylibre.com>
>>
>> hwmon: (pmbus/lm25066) Export LM5066Hx config and actions to debugfs
>>
>> This commit exports LM5066Hx manufacturer-specific configuration
>> registers, send-byte action commands, and black box block reads through
>> debugfs.
>>
>>> diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
>>> index 1100d30fdcea0..59bcc9b4f2561 100644
>>> --- a/drivers/hwmon/pmbus/lm25066.c
>>> +++ b/drivers/hwmon/pmbus/lm25066.c
>>
>> [ ... ]
>>
>>> +static int lm5066h_debugfs_set_byte(void *data, u64 val)
>>> +{
>>> +    struct lm5066h_debugfs_entry *entry = data;
>>> +
>>> +    if (val > U8_MAX)
>>> +        return -EINVAL;
>>> +
>>> +    guard(pmbus_lock)(entry->client);
>>> +
>>> +    return pmbus_write_byte_data(entry->client, 0, entry->reg, val);
>>> +}
>>
>> [ ... ]
>>
>>> +/* Writing any value to an action attribute executes the command */
>>> +static int lm5066h_debugfs_exec(void *data, u64 val)
>>> +{
>>> +    struct lm5066h_debugfs_entry *entry = data;
>>> +
>>> +    guard(pmbus_lock)(entry->client);
>>> +
>>> +    return pmbus_write_byte(entry->client, 0, entry->reg);
>>> +}
>>
>> [Severity: Medium]
>> Can writing device_setup1, device_setup2, or adc_config_2, or triggering
>> restore_factory_defaults or restore_user_all, leave the driver's scaling
>> coefficients and limit cache out of sync with the chip?
>>
>> lm5066h_setup() computes the shunt-scaled direct-format current and power
>> coefficients in data->info once at probe time from those three registers.
>> Changing them via debugfs without refreshing data->info mis-scales hwmon
>> current and power reads by up to 10x and writes wrong limit thresholds.
>>
>> In addition, restore_factory_defaults and restore_user_all do not call
>> pmbus_clear_cache(), so pmbus_core keeps returning stale cached limit
>> values until they are rewritten.
>>
>> [ ... ]
>>
>>> + LM5066H_DEBUGFS_RW_BYTE("pmbus_addr", LM5066H_PMBUS_ADDR),
>>
>> [Severity: Medium]
>> Should pmbus_addr be read-only (LM5066H_DEBUGFS_RO_BYTE) instead of
>> writable?
>>
>> Writing to LM5066H_PMBUS_ADDR changes the chip's target address without
>> updating client->addr or coordinating with i2c-core, which breaks
>> subsequent driver transfers to the stale address and can collide with
>> another device on the bus.
>>
> I don't see the value of this attribute in the first place. The device
> I2C address seems obvious.
>
> Guenter

I agree.
This PMBUS_ADDR is writable through smbus and can be configured
when ADDR0/1/2 pins are open. But, as mentioned by the bot, this
generates inconsistency and potential issues that are not worth it.
This will be removed in v2 then (the address can still be configured
by hard-wiring ADDR0/1/2 pins).

Julien
