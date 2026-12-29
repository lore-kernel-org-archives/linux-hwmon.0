Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565090;
	b=maaGHADDshtMoNz/DTB3RGq7TBdds+16nwAZ0l42FGipiM12oDNUo2n9jTfXIVF9PU2Z
	 qPkXkEa5inyGVOTYBLLRS25LSYvm9fTvlL6b1qosY6oz4WyScQiGM+nmd1E5tXDGNDEnP
	 zgebttwylDRbpH3aYzuMagkQA1C7A1IgMigue0GV7BAd8ToExnWe7bpl8P1KmbPhXQsBv
	 idJ2dPAfMSbikYIngX9IWbnT6+V2TR+OzbqxuHpzPGWVI5WYurEZFRBeCxfrkqxn630NT
	 vq9KnVlca3KkzvYbmN4LUxL3d1FQnfFasLvnz01/z5zgHjNCd5gO2bMLFLjZDJ0CR1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565090;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
	b=fjgydSEbIsM1XDBmDH04r5NuFZuFbNmOsVmEdGp9PXUov3M4sAMhPS9cGE1n8iVRhwRn
	 Bpv/723WQJIbEWy+weOWs7wEOTPFoG9Yty7rWrYJcHnXhQJPNwtDLj9CdxM/lfD3SXnqM
	 EIgmFRJx9OG+KOfn74ZSjocZABYzgk4UAzaii3FvJPzxJlA/VnMlF4mLry44I+BWN6ci1
	 tgO/OgDkSqSSfgwagaVr2INGV91xohqEfuV/thU4YTdnIH4VMtlosR83Z3ikd9/lQgoIB
	 A2DNFu4Yt68u623pUdK/9GGiSBZ5IFIlIGu45jMfysGwyp0CmbNtOvTvK0ToQDzQCHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GKR+DlbC;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AC7606A335
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 17:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2AC7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GKR+DlbC
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so2923499b3a.2
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 09:24:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565088; x=1799169888;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
        b=RvzNwtX0Ngxf6AVwLJhPkGEKKJOf0NbrrUSakUrIrWs+bWRUql4BnH+SLugycN63kc
         RgkUEFF0tiVUnYAs9PUGA3NcfRsKUzG5WxmJ2P+Et8lwrY8u+uQZ4gvuxN75kPg2zrMQ
         ctx5B34EAP+j2dL3kTa7mz/+j9FuY7eSD5xchaX614p9OGXdhZACVOwOvRetolRgC1qK
         p0fVI+1tmIRnahYBvwgPmFyA4oJSVGTnI0vW9K+G/uZvndcB+Tsb6qtbI6G9PsaNOBog
         GwLMeE+CcSYWoF3EwsC0qaJkG4iThiTK4uj/JknjOe86G/z7l90jaZNp5xwLjQUb79iI
         FpGA==
X-Forwarded-Encrypted: i=1; AL+hErEBtmUVsCR4Nz23D7Z9nWida7PXtoyA8dsw7h5n2Dy26y5WlzYmo5kLfvW+WvlXTHCT6LDUuNFh4F+oXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uELSCDeI/Mq8EEJ71YlPh/iwt7sZwttzauuCIXy34n9lKkcnbpy
	Yp1pL0lKIclRXvZeXqupWtqSSNamZltQPOv04kmnR/6bZN6f/beyiL0ZFzttQhUb1y/Za4LCI+A
	nL2j5fKIa7AbI0cE0UqaDZC1oLHnWkCPLmI30FEk9k1PFZKEwkZ/XOy2DMD0xfccVyTjsRl7VzR
	xx+ruchtyu4usy0G43K+O3t7ATcqRPqma+GnBTnAYB7svlJI2Aw6O4xEsZSbqz7n2paLwWGSh8p
	++ypnBjQd9/WunH+ZXRLME=
X-Gm-Gg: AZFdTZcooOxsSh+JKS3tS3g+ApyF6kSXxlzI913Df7C+YGh/j3NuHjRrb9qFzO5ddrB
	dtOClnNv3uo2GmNJdVt/qeY3X7Bx02LUhBWLqw4HUKYcHPUPvfi9JxR87WnBmkZyCu8y1NqAN5d
	0SQuua+b6POecxOm+CXU4tXV6Wncqan5xtf6mJOUliX4tqp1gnEehWyEAZa88pJf+/TBfOL7Af2
	aP4kZlzNXfxiWxSf5xEZssr4jT5L0J+3AiZgbtVLwZrOOUemNRnwsSsnIAG9AaZyLg4vZSQ6c9h
	xsMoFZn5AzGeoinCGTav00yPgKKa+yjrfdjlOvC2neLMIRck5zF0WMqBChWk29iwCMQuzBo2Uir
	k1ODX5Aa6ZxiwKPChpbeBjTQNb7dgtYGikfzX5Exk1sRInIzodbh5yHcKOp8sfgAZVvML6nJASf
	UqpiVTtg2NcWDxPKejl1UsQcPLVCtXvhFJf2ZIgn+Pe3fU18TOPtlZrA==
X-Received: by 2002:a17:90b:3844:b0:3bc:ce5b:1f17 with SMTP id 98e67ed59e1d1-3bcce5b21c6mr1065246a91.29.1798565088172;
        Tue, 29 Dec 2026 09:24:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbe7c506b3sm14205481a91.7.2026.12.29.09.24.47
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:24:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso9327067eec.0
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 09:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565086; x=1799169886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
        b=GKR+DlbCNvSNSXFi1OMi+WswKuZ12AlyKHgsJsBMhVWEnmle2ntx4hwSw86QvwM+8q
         rq3h2QrVmWErKLCIEttTw9ZqhzP8VNx3ORqFXGrf+msuoRSB/qAToqUEZED/vmDRje21
         wqQKpzPSVgUb+aqC2+KluK/Zu3bm51fZD3AXg=
X-Forwarded-Encrypted: i=1; AL+hErGqhSF4O4W07ZVyES8/04bmhJ7DzKjP7tfKF78AoABq+JOZKmCUI3LSbcAvB+B55U8pGm0bSXFtpDoHMg==@vger.kernel.org
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr22032213c88.0.1798565086521;
        Tue, 29 Dec 2026 09:24:46 -0800 (PST)
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr22032191c88.0.1798565085872;
        Tue, 29 Dec 2026 09:24:45 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92976535c88.6.2026.12.29.09.24.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:24:45 -0800 (PST)
Message-ID: <41ded3d1-9f1c-478b-ae10-821ce2d11b01@broadcom.com>
Date: Tue, 29 Dec 2026 09:24:41 -0800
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
Subject: Re: [PATCH 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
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
 <20261224073316.285601-2-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-2-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.
> 
> Add its compatibles, and BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

