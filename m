Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565227;
	b=iNrWbkDWsWxC6OtH0nQ5oP5+bLquSEzJMv3RRWo+AOs7AetYgzwi0GVq8mtnLz8xDpJ2
	 rv8mQWsuHsA4Z9MYux5xD6A0NgFwxEKRDJKJFFJn20LvbsePLKVe9wfskD0FEFBNkFQy2
	 Lr/J8iLdZM35V6Xd7x42pyE4qnJJ8tgXpBybqJmDmJfhf7pWn1qLeFHZ3F4kVIo0ja0I2
	 +MIL621Y/7k0Hojow0GlW/NRtkH8goLb/30Qd0HG/66xm2OYeGANwF9DTNYgiU4FH51E5
	 UOWSDrqA7Q/cHmiqWrSYRzjMngU0DkR5T8+APm9ptey4miu7Y3Xhy0vrsNbmExHUR0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565227;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
	b=EdB+rEZ6VGhgYXRwwQ8bgiuDG8FaQ6Ok0cDVVLL8Q3JAPsP6/3dXX0dgwB7ZCijebPKq
	 35s8L/ItKDAI6fqBbe0QVCYut7d46RUtNcmB4gUzi9vWkeRsvnK9c3n3ia1m8JgRvAZez
	 DD9UsvqjXn+queWyq5J9aAm+sIGrD3j0PHzE5RDqaNnPlSCwzRz0w8RQDXtwd34JxYuwT
	 5f0uuwNI9T/ZQNlx9FxooRSXoYfkz5tXMrzSX6pq0TYxOxv1s9RuJXfimZAPH5IsSZqkB
	 RYTy9t9SyHKdzA/HDgXrGbloCZZqVm/t6TCdj5JCQGoBTM4W8vH1O0uA0Kxl4YjVo0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="IfMfT/jH";
	arc=none smtp.remote-ip=209.85.128.225
Received: from mail-yw1-f225.google.com (mail-yw1-f225.google.com [209.85.128.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA30606A69A
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 17:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA30606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IfMfT/jH
Received: by mail-yw1-f225.google.com with SMTP id 00721157ae682-8b4f4095a7aso53916767b3.0
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 09:27:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565223; x=1799170023;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
        b=AnlvYhrDplXcSBSGEgiHCYPmUZByBufKnDTtsOKf0OmWgVW4a/4JfLENa+r63hiPtf
         93WS0VBsLFw5HVHS5ayqAeoomCvm4kSUvZyIQ02jpJ/jUOTOfZmCR3Fw0Y2HLatlc60d
         MX83eHYJswerOzuU5mdSLZHdaicVWsp6/tzSihwjBLhArRKXWsO4Qc+RCGqHdfyMfRH9
         P4P6BgNBPa7qFUWatox1lXs4NoP+8wJSJwx7RSf3cuZvvgZhCeggtNFKko6Bo5V8duHn
         c0yJNF7e4c2OVevGfsPMonBNIknkWhvcMAKFDbhl44XGjwwSL9hGsWJmYpJ3J/5G7KuW
         n0Nw==
X-Forwarded-Encrypted: i=1; AL+hErGTe5W/xEvaOesIIfa5Un1JJBK40H2iFwpya6tedv8/wOD77iPlLlxBLFOKxihNiyERFW8riC9SHAc2aA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEvmMbETsdUER6Lf96n2CA6XQEfgpYfqGs4nfK+t7Bov+31jWZB
	SFSwW6Kgi/k+dzS7qSlCXmIKtswwUmo300IbXO3ASQp6D2jnss66rzCCfrCwED3sZJeDbcsC0Rf
	tNGSXkP5MtYtAdQxgvIBeAMh1gN1wrqsRPWGDXZK1Ou6ZR33e6PoUA0WnMahxzpa9PCrA26R991
	DM1u+PTKPkjw9JS9CGXMT6fCZ5c5KoGaHVjJLC2W/8RX4kysQEXOR7k8S9qB6RlvaJVO8HELAsj
	7xKhEj6azAI8UZWkyBOTTs=
X-Gm-Gg: AZFdTZffnCqwcGbDNwn5+09vRGuqtLrIxpYEFR6g52ZCd/oCKaeXiJJMz3DDKR3eHGU
	Xr+3jMiau23mIiB4Y3xtiOqOEO7H9SmpnNQ1WYykomXpP2NvOdboP3zlktfQBNKsVUSD1n4MkTp
	y6U3oU+XNkahA5Q6MqyVpiAhs1hMfWVsNbKy0v53mPQPxjMOy3qmBH/U1wY7rPR9JdPNvPKJ+Ml
	KfiJcACz58Mimraqw4HnIcA83dm5oQnLI1xCKR2i1oKABMdfZyllK3teEifmjYlcgVzMfFamxLY
	YBuVlrHxMspvvBvuFKlwO2KDu/M1Tk2l7Oez+YL0udX9PG/qe0FFdOzdagTtKkQyS2iVXjXV0h1
	X0KQwWCVP/zK/O6SubdCsMyxFd2IdXNBwv6a1KUbqiiAoLzMK8ZjRhJq8X6TJUsyX/0xUa6pMoV
	aQuQWF8FWyqeyxNj+r8YALGsALhNuEE+Ob/8PyvUh/XVxVIIHrq/fr+A==
X-Received: by 2002:a05:690e:b8a:b0:681:f25d:f0e1 with SMTP id 956f58d0204a3-6820eb47ef8mr8209261d50.54.1798565223465;
        Tue, 29 Dec 2026 09:27:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681d94a556asm841101d50.10.2026.12.29.09.27.02
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa7b42477so11594365eec.1
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 09:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565221; x=1799170021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
        b=IfMfT/jHRkLcxV9mzjo5Ht5BCpn9oMCmoFhrlv8aXPPpovuXa2oI+i1pJSFlbLV7U3
         AGh+MPfIwvFL1deTshORdY3Lz4C4o35C9JPDDILhMk+57pBeKTjVg2PiW3GLQnw8g5cF
         uP8sREHOIsS4swF1flZdgy+dKPL0eup5ONEU0=
X-Forwarded-Encrypted: i=1; AL+hErH6P6IMvpzVEv23+yH5XKhvqlC49b7bnwxa0jUalJ47gCqEMWW6jtjjBWEfitQpwCziKfENYdhE3HOuLw==@vger.kernel.org
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr37965904eec.8.1798565221198;
        Tue, 29 Dec 2026 09:27:01 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr37965856eec.8.1798565220553;
        Tue, 29 Dec 2026 09:27:00 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm89665563c88.3.2026.12.29.09.26.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:59 -0800 (PST)
Message-ID: <6a398b0d-58ba-40af-ac43-e1a46348ccac@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:55 -0800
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
Subject: Re: [PATCH 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-6-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-6-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Move the clock table to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

