Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565332;
	b=2s/mvLcUPlJbsbZtLgBqioUtXd+GqvFyuezaWLr4uM994KjAWy2OqvXZUau54B8Chxgs
	 533P8KZUyA4/MzKTkUuvR+Nza7BJlWyCOPQgTgOxhdRI1gZxu2CGD8nWq4wLV+Xx6c+ce
	 KmwYIeI8circ7mezwsSONC0Z2J8YzKSFzd+vQSDO9jmz3y4BVfgb6AZirwtpYjTRBbgDe
	 Vg01cZ1XhwKa51mk5OMjQZbem3MQy18xxR8Y0+6A6x06FcytUDIfWOwFxTZlJGU3uFGKG
	 KN63/5UCAPu8mkwhqlEehNRL8T/6fME0Z+4NTSg11oOWQOserLiTDB+riKi/b6LU3vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565332;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
	b=Cby+9RqEmwKLPYl+NZMdbn6VahGzMiQJ/MK9MhcitKFMXja7J1TI87y1ib1/Vr/zsWFZ
	 jfM3x65y/R4iS4DUW6Zz4kHvJaE1ZVzEdHIfeJgN45PzXWQpv9yixckFMHySiBgUpU/xO
	 xvRNm2nKQ5VQMNvYd67YdvSsaOifjpcc8e+F90bACdELV9IoGG7dqm+hQcDTX7h3TR4+2
	 Fwj1uR3PIZd50zyMCApfq3XhzEFfceTaWVQtn/AJyYUyDdXXJ/fSDKrqZFhrMrIb7aSd6
	 YQ3FbvmxkWikxFkbz/e+6WtOV5UQ7Ge/EbBicfVXKA+cqzrxVGSz8fZ4oGbksjDMhrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A7JTLsXk;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B026606A682
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 17:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B026606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A7JTLsXk
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8f262056765so3149341b3a.0
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 09:28:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565332; x=1799170132;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
        b=IbleVaH1o6fPYpQRBPQWR4dC3Wi//WY5yGyutmIEdogP5ED1h07usFtnRGanWvem0J
         Q2PEpuIM0F8xH+BEixWu2NxCmHWxcat0RwPgSQeOHbPeSvXYGIor/I7x8tNYKcDgTpjE
         wb5iRANmp51fUOZY9u3Jy/RctMF6AixXFJeZ9aLhjGdX0A9aoAKVGlO6Ep3aDtvP6wp8
         0kuL/c2XwgluzuI2zA/V7MG+3OCPMLWb0ZQMhJflpyL+qOeGQpYYBpDfsk6p9nApMokb
         hrUFyDfFE+4vNs/kAYP42uy9R8+x1a2oI35aGhqrxXbyAaHo4+I5592Ap9uZqy4B5N3w
         EfTg==
X-Forwarded-Encrypted: i=1; AL+hErHboDJYV2l7HjCoOIxIdyNS15dHNl6JdzVbavpBaWLrTjRppkLq9XfLCdPlKCLUklPCO5imxWGsMs34Iw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXJAWy2LCAPbiCBjfasTVmT+7S19E9tulL3NBZybbL1qIUfD1H
	+Bc2Gnva3QDLPr6eI045+MpKisGGzxyAjO1jhgf+Di4v45uxhKGLSkgCXwMTFPnWhOBiJAUxMGF
	D1Qbjy/L2dUReyHtNmbesxx8f3B1YD1Ti880R008M+WmuXuL11ddw0/w38jAnbPZSuG6/we0k2G
	8GK/CfvC2xvqnOJ0altwKj3Ef/H2ovc6+a5FxOfgO26D8vyUsxeZ4+cbx5PctHBXxhTWhNvyIZs
	Xq34o1xkczhvq/p2TNswUo=
X-Gm-Gg: AZFdTZf6lMABNUVJED7xjN85mV5BSn+5d4pXjNnnbrRBLJRQ24HmRcenYOwyfE1Jepl
	8BXyp+o8lxeqSsjTOVtIMDi0kVPzfaUlXei5v9XheGtEjWifedeWSiIrBj4nqQt7bXUA2OF6u65
	cns7u6PMtOolmN77K2TBodUcnLZ8eA3OZ7K/CnT7m4VDFoJs8Z6j/N4Fs4y5kK1dln2OdTnAn8M
	qIapQ9MhPTJQmDe4og5fNitjAgSluXOXHHMlEh27kQ2F+xbeHc495BVESDuTqGjcR5IXQtmO2Nz
	Uv1ca7qobBAcKKqOFTkpctpwHFLCD8A8r/oMgpwxfT6uANsTZOsHKV6vKeWN15r0879jxWaVHGG
	3sn2djQCM8YxTRQaCBeUk46035BmKJs6eryJNsn64QIUYoaIB1NESIjlslw/AaPnwKHcdYqYQSy
	R4NMW4CEJN1H1PUhjoTt1Vr+Q8iFzlk+IrcPzHCe+pLgG6nqGp
X-Received: by 2002:a17:90b:3c83:b0:3b9:c48b:953a with SMTP id 98e67ed59e1d1-3bbbb4749damr17261750a91.32.1798565331697;
        Tue, 29 Dec 2026 09:28:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b6ffc46fsm22272423a91.1.2026.12.29.09.28.51
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:28:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aac41160eso615254eec.1
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 09:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565330; x=1799170130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
        b=A7JTLsXkCdxLQy/PPYnbQuEo9osGjjF/Gp0gsKtFPQriCTMB0DQUZAdkZAubzQ2ghW
         7lkVigBYmYhCFzCq2DCNn2XIYdfcmZ3RN90+3/th1JAKpXpqqiH6KorAenCozE1H0Eoi
         5iNGv4lee+Y3i8zX4Kg1S0iyGsj8D2abi0FzI=
X-Forwarded-Encrypted: i=1; AL+hErFeg+gAzPuLIEwmuoYZ4jblTN24+E6GDVkghf6vGUI+FRIQhgnhSDzG09Na1xmN2PYQJnIcIq6Rn89jcA==@vger.kernel.org
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr36533776eec.10.1798565330012;
        Tue, 29 Dec 2026 09:28:50 -0800 (PST)
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr36533717eec.10.1798565329192;
        Tue, 29 Dec 2026 09:28:49 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79046831eec.15.2026.12.29.09.28.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:28:48 -0800 (PST)
Message-ID: <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
Date: Tue, 29 Dec 2026 09:28:45 -0800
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
Subject: Re: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
To: Ho Jie Feng <hjf3108@gmail.com>, Lee Jones <lee@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-8-hjf3108@gmail.com>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261224073316.285601-8-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has a PMC3 complex with the Power Management Bus.
> 
> Add it with its own specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

OK, this one will have to go through the same tree as the binding, I 
could take patches #1 and #7, or provide a tag for this one, which ever 
way works best.

Acked-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

