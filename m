Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565110;
	b=1YY4+FtFxw+ZqBzQNlcSFJZMZoLg4gwLP/doPYsWoKzJErIysiziWaa+scVocz7eTAcO
	 mwYKoRtmVS/0eV09Ku1n3/x3gZ97aZluHuZyj7/dbJ+rnfjw/RAAcBS6O6bHbqAYVUblc
	 Vl1FzUcxOVDLLloIujDB2G1V5QQtG5KdGeH2uRC6lew4L3qZJeZpVxIVbdXeJ6hXyOy8W
	 tnuUVZNwXBxhJrE+kmhDLGQAhuqmi7NLE4dX0tqBzJcDGtOJwUC2DHhvv7c6b3YaBtmfT
	 hrOs3Im1wevl9f0m/E+sE4Pz21sYeGyuhJghkWAPw+uaCwPpZ0/z5sbTe+EqYtLjG1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565110;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
	b=0BbC6bj3eOdlQgteB350lC3l7fQ2JwMzV9is+wy0VOJWkzLEraZ9bJQlgiIULLbSnvXB
	 HuD6aWio1XMnQtkqCL3lPcbQJU60nVGsBvpqIr5WUm79TEpMGyL58zfllyJaUT/W3xlye
	 5qidK2G0Vo4FhAURXS0ESoVjexAsNOYAVESIAUmVoA5UwthtPuekWugd72fMf+ZfBmm+N
	 EnZbX5jwVxn5MiaVqARY/IFaLLHkxcN2JbLKEez+OH4cx7vqu0BaHJ/24pLuK6xP/ZmjL
	 WWKwc3NFak2LsciYaY39adM5XvBsG4qwF26rDZp886LQK0uWHkhrRPluzHppKjPJcxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CnHcb3gm;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB54606A68C
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 17:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB54606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CnHcb3gm
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f8418cf993so9752255ad.0
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 09:25:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565109; x=1799169909;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
        b=wPIyVUaCcn+dGGkPxobL3DcXsnRuQjrn8MgxwnLVG7TIrPjEjmi0EBVZYUUMQmNmhg
         AzesLAbsf1rpG02dqT1FBWNeTKDTxNmds/2yMqqT5zfS7bCJgRiF5MFxGdWuKulNHPyH
         CoND7FJ7gMfJMehP+Sim8zjiwTYhc8gYuB+LS365GHgl5feTaST52TBivzkrM35zhU6A
         ZIDvT1TDOZ4YTTJTs4q9/Ur3edT4kDJ+Rk/PKGQ3O12qOUFKYSh4fj3F3RmOycLiEVvR
         5DKL01ceWgUMy4RtdbTwJIoy6OAqND2ErYpXTTQ00macXZpYOzvVhiRLnyMJ8PG0vGBq
         VxhQ==
X-Forwarded-Encrypted: i=1; AL+hErEqGpS49le3Qm+mSuw9/Zg0r2ZOfxxkZztDwh4HsempUU+DOe0mt2Ls7kTdmrLe9m7zDUEe8NTkWBI49g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpB3uJgQdo2m2xNEdV5daD+eink+Sotq8rkZDvjtNmISu3aycQ
	hUeMMPg9MYw0TCyV+/IKuhnDZvxHFYZcl4GjyQB+/wsge27qpJYTVbIAeOxWPoezMLvAsajwCK4
	BmtngmXNWyTAAKiIOZJSetWqKMpC7o2rLxVtun9+NAFgEg9k2i4NkdHJoRKRHXmGFSXwM3sL+mi
	8HYriUsYP149H09Zcs/cs0Ls7j1eNy8bhVuc3zqmKx0HsG41YDqh9HJxo3lNbI3Qiwm0YjdOc04
	Cq7cCTZZ9dPcLgT/p0c8Qg=
X-Gm-Gg: AZFdTZegffwBO6Z88x/ZNmtdhJ/zLMmRnf8d7VPrDUGFOurKEEYbbyJpztaCBQx49B5
	4Liy/ArDKt0CvIhWVtRTq6AIhSfmF5TsCm5682Wi64ktP3b2C9oduzMk9RFhzVbqPA3xKkf4OZG
	wyPwiq3JNt9C/6BN5EE2HF9AEcxWlhGEjDq95cnHolTabLA7ZVIn5nmw8BdbNP55BpneTYjizZ7
	5qeSCgAbakwFFnOO9MPfFLrzxUvzSQd1Q7zdBiNyLAfP+ZI3fkLyskav4ZTWz5XmvLw0TsmfrMJ
	5bKBRzPTZrBXM+2VZ3O9aJvp+q6pwGtKDce3Yn8gvQX4M3b7XwOXwAwnyezl8l+SJmUPolhQsh5
	6yFkGeO/npVyBcGHcRN5A6pD8fUCVP/iiCwKom8rDCBW1/vsi4jsLvYu/8N0TbZMhI+d867nv/u
	VGYr9YfI2D1BT3HYSePpBJpDebyt/4mM/bujZkuoD8OanRC6My
X-Received: by 2002:a17:902:d58b:b0:2f7:6742:1c98 with SMTP id d9443c01a7336-2f77235fb80mr203117435ad.42.1798565109311;
        Tue, 29 Dec 2026 09:25:09 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f842fd9fe2sm1058465ad.50.2026.12.29.09.25.08
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:25:09 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso9171475eec.0
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 09:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565107; x=1799169907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
        b=CnHcb3gmyb4en3FzexK47km+Ff2r8pBP+4qcTx1FBrnUxSDDtPoE0Z+RzFiLEwfBpw
         aX6h6j4bzX9I2c/i5UZ7cmCzAi6Yo2oNDUWWlycc+SyFTfNvmtNhEF+JRSF2ZqXqxMWm
         7MVQcO+AhN/14/0ZLE2rSYdgbvuSiSn1EUGTU=
X-Forwarded-Encrypted: i=1; AL+hErGm6/8UWvKFuZohqncW14DJix7duUHcbxONVX88wpp3Y9C/y00iNN1eb5bM1sxZXaCqoY2PfgnLLmOGYQ==@vger.kernel.org
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr33424190eec.0.1798565107082;
        Tue, 29 Dec 2026 09:25:07 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr33424125eec.0.1798565106245;
        Tue, 29 Dec 2026 09:25:06 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92978281c88.6.2026.12.29.09.25.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:25:05 -0800 (PST)
Message-ID: <fe714228-1686-446a-bc10-220665b1bfbe@broadcom.com>
Date: Tue, 29 Dec 2026 09:25:02 -0800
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
Subject: Re: [PATCH 2/7] mfd: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-3-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-3-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has the same PMC3 keyhole interface to the Power Management
> Bus as the BCM6846.
> 
> Move the cells to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

