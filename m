Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565201;
	b=BoU5ClTxkZTrzv9Px3pOlA3IEECN+1dEEmu5IOIZuLz/Vdaj5iK9oBGJFe1Xqm8Ke9DE
	 U5a1FvuZw3NzgDRKzLQHwkBKig8Ir/lAlbpYIY7KqpDEsr/ZeP1YuiLArOg16BC7txhfM
	 yEUAmYYi82Fmy1HPMlcowJylJDlww0anUOd2m+Gffazqvumr8csYUrkCwlWYD9Qgfkm0h
	 0pjMbpx3+mvILT+qX9qjsTNfYbrEUtLv4hm1+KU2oSvLCHCacGlUso4pjsHrgbMRutRyd
	 YGUzxL9gybRt7kG8qt2Cm6kg8BPELGV43e/+8hvZEU/KGD8ZWdOYfZlJxUS0pq3MU/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565201;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
	b=wVWbR8Slh04xt7eAd206lxJu5da5PKv2y3kELXWrrdVQZQx8jASw7UVP+lN8BPIDor6w
	 nBVSEVc7si84X7g77CAOc9LVxvARYu/HGbvDdOcSUOel1AHeBTBvo2KttSdsPz6egqdr4
	 18sDFuyLmLHh316dKYFISb7cWAFRMrqjgEZmPmC6HHEuO0MotI0sltph6DbQFRvIyDYeI
	 vmt0VHi8KckDpV4GUUfKgFHRXnnSGbpbbNy6+Hot1l123Gz+XREB68M5NtFZ+80DPFCd7
	 qU8yduDDIWy4FXbodnpq+jtbhWgvVjA1egso6xXqOiIWAEup1maRX0QIdyQ7rHbt1dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ECR9N0Im;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E324A606A68B
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 17:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E324A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ECR9N0Im
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso44122685ad.1
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 09:26:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565199; x=1799169999;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
        b=W/NfvzqQA3DH2zAVw1A+DIEnSdhLUOqyusuAS+r6Y2TU2ir0nwZ+nuQfFday2QyKNH
         ZaqTFCBABM5e3h5mRHTm+0q0xYWMqJPHIuLBaT4Bm+lVQAKX4QtZzgAp09FTjs+FcjE9
         63qzv6Mgz+b8pPLCYHlwXbt1qR4Av/bQG2HUfg0B1eV04vLOqtZdDuObrUJXXnqf2q0B
         Pe8kB8/YBnSM6GShIyNPTRh34Yc2VnbZk9pQ+qcoTmMgNAPs+F5lQotxcFKpkdCFeTI9
         NpYCxZZlS8jgPjjQ7azkEU25uRHVDVrQFKBDr2xIQTFx/9d5fEbgmllE/WokEOnehitg
         lTpw==
X-Forwarded-Encrypted: i=1; AL+hErEIotYDsZZ8m93cgRi+5QMrfZEa9bTYYW9jquNDSFAZ3EZoRi9NfobmYgANHfGC4WVbKRWTaTxlo0pO7A==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9mHbx1eR1Y3ybn4Zr69w49N0m8LXoEW6iShkq7KlVZ7Zufp2R
	z23hyc3alTfkMUbZS/ytWXpo5bwRf/Yd7aD+1X1oEc1TdgcK59U7SDmYW0eQ4SO0B+SQMS6tmrL
	yRK+mHzYiEvPXvbIgHvq2KkQjy5OTQFQmBFOwc01kKBZc88SAoaE5KCbQgRDyaBHcqKG2WZUoeH
	U1lbOvnfjl0kq+Nkc8aonk17AY+7r/xUBJ3sAvBreI/a/mxBoEA2GCzeabzecfLkSsVuR0TjYUA
	wyUfrjBE0/EB0/hiVBtpwU=
X-Gm-Gg: AZFdTZdVy4CVEdRGGrl/yS8wALdDx6DBAGJedyYTaj67YKJT5vFCaGthKKc2t14VzTg
	NzREEPG9xLwocQ2xZ5Kgw/Wg+h5Mn9/4mAQ8ojppA9kbyGJ7H/NavjTS8pm882nOBznIORt3Ncv
	6PU9cuKgTn2f4cjXP9/Oi9BBFi02OL5pefTZNyZN/5Vo6t7w1gB2+VFzvI0mv2fqtYMLdsfl8fr
	sqSBYVdZ13R7Io0jyZcGV8T97Sbcd7AbkRZ3goH+NkZAVdWHyLNZctKtmn3PpAxTIdOTX4yQW5Z
	0hLVt2GYbjuDNBWKyNfcSlE3OyQWmFQ4oeFPnmFz3ZgQgP7MncCK+vm5dRxHuDS+uelDdzYeyPu
	jN8TSKpsFfc9D2HvDvOSlrbrXoxdINvdiJMsnPloop0ozSNDjSeXK88bEg3s4UKMQ/U160r2qHa
	eAscO9hI2QlT4ygRVMqX7hPeBELmTt8DgawF7Sz2z0J2g9LeX3dq4=
X-Received: by 2002:a17:90b:4d8e:b0:3bc:33f:6489 with SMTP id 98e67ed59e1d1-3bc033f68demr14184383a91.5.1798565199351;
        Tue, 29 Dec 2026 09:26:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c5b9c76dsm8566857a91.4.2026.12.29.09.26.38
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so9370608eec.1
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 09:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565197; x=1799169997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
        b=ECR9N0ImyDvO0b/NJchnm1dv0cYwVx8DId5ecOdZsDQclD5JF79cDrbgOF8nKA6qZi
         h5CdLEFGGrCl9Iwk+xt6pKPW4StOc8TXHA+GN8EB05K/32ORaMtmS9CgTkpzlENeLbAl
         5M8KC9MHVucXENRyp9KGx2Tw8bp9HD3fWlue0=
X-Forwarded-Encrypted: i=1; AL+hErFPKVytF5Pp7o/pOsouDqWfLdgVJTuoXh5KdfCBgCXNq82ldn+LZR/4/G817jxoQNRyrecP3Nowl/N0QQ==@vger.kernel.org
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr16378781eec.0.1798565197313;
        Tue, 29 Dec 2026 09:26:37 -0800 (PST)
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr16378731eec.0.1798565196511;
        Tue, 29 Dec 2026 09:26:36 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm58952470eec.8.2026.12.29.09.26.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:35 -0800 (PST)
Message-ID: <26bfa7db-c7f1-4f26-8209-c7c2f2c02d69@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:30 -0800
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
Subject: Re: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-5-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-5-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Add the PVTMON acquisition reset of the BCM47622.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

