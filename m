Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571647;
	b=XnHDTmwSh5iNeCHOYPZb1y0rX+Ei0uFu1ZthN4buPAZ9cN3vuWZ/q5jlC0MzgGOqjUQa
	 J2yriojjv48wVzcaGYIxU72jEfrcoRWKbXRsYhUm183U8uKkSpglJv8bldQy6Sk4OMPnO
	 7vi38kN799JMTr9gAC6kKGmi07EyGvClxVA2Mu3xsoebWu/zCZ0e4vVAz9JXwwKxHmEIQ
	 ZrU04Icqg/jvnJOI6IkPjSYqzqCyDdFvvJoB3lemFT6ogdqt/a6jctfzjAfTJ9Wf80GAG
	 3dpjwYWf//Mj8l/8F8feBggncybKjfhOB4wFKWQkNX1J9fZiPr0RcLE7cgiGuBtYm9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571647;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=WppIX4jPuUtTDBgHMBaNC0HtBmms/oKhc1gBAeucEe8=;
	b=pcTx6YCKiHDKGCRmkC2hvjF+H/7ia335cFfojOcOfpkRtZzBkilEVo9alJROby9fEQ9z
	 UAW8nbs9TxrH1VNFxiPZcWecaRwtvN9vZCmTzF8KlQf++VFSjCNZ0nK+Gk/RcTLpsLX7y
	 4/uAD33zoP2XnoLeat91Mk4QCUkwa79LCasF1NdGFhcF6RK1XOokrDuLOI50KEjgZa3FP
	 o+QWjnVT+a/Akogkf7NLTpCA8dfJ39MXhlwENfMC+yvTKqJiGl1CHIRmeBEpaQvjEZHu+
	 F9kkAX7SdXIOJr0zPOEF3qP7Z48vMUmmtiqbT+qbRr6RwsEeGyeC7eKHnGXjbEn7O9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=apJpMNff;
	arc=none smtp.remote-ip=209.85.217.98
Received: from mail-vs1-f98.google.com (mail-vs1-f98.google.com [209.85.217.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F336606A31F
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 19:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F336606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=apJpMNff
Received: by mail-vs1-f98.google.com with SMTP id ada2fe7eead31-7dd7e1487c8so1874832137.1
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 11:14:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571645; x=1799176445;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WppIX4jPuUtTDBgHMBaNC0HtBmms/oKhc1gBAeucEe8=;
        b=ve3O3sk3sW257S+HnIzG+Jdq890R8PXpxmqvXeGWY/boarZuKnMbaFhyTz9lVhWNKJ
         sHJ4cdTIoAfsH20R+M1thp9ID0CApoQnnqzIbAVI/XNYN+JLZpKk6bxyLQ/L75dprrRv
         N3Jp36itBcPt8HI+NSzayRKUa8dUr3+kCdeCpY4lhUXa6L/1DYX03YoqD9LczMPAr+Da
         DUNievLZaHLolUWS18+DnVe0eUiEgWlWx71bs4/I2ydUYKqgNauZKydg6zLRF4ae9OPq
         ixL2hZ6g7bi0ndXvDCdKYKFLbajR7Rsa6l1jM7Mor7Ou5SzOxmxtEBzpSB0vSmmk7Syt
         s4MA==
X-Forwarded-Encrypted: i=1; AL+hErE+hum3iyGHSNANMQSEcdY6wSoWcB5jZV3KCSZtByyT9SYG4MfvMPIWBo5snOu6FfoO/RYXUtBXaWC86A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdcSEDIJmd4LZ8C0UK+w9isPPvp5Q8iEw0WCKWqQ+s0sc+pjR7
	KAvKhBfsXzjV9Cahp3PZ0D8330ffPAkFXrE/oSCFbjJRyhwxOZgV+SSby+5q0yvggkR+ojJGx7/
	+00faNGiardovMo3eK9ums1yY7toNc4ci3YbM80Qhfs+ejw0ZV76+1a/Kytd8UyvMyjgpiUGhGM
	MiWx3WvX5Z8Z9I+Zbm3CHNn/ZUFILagI9PQ/W0QkAteGgrS8kZyTwisXc8R9Cd5n+5/JVDTemfU
	CZEccnitzA9bGXCKdx5vyE=
X-Gm-Gg: AZFdTZfve1amlAlEOGp4ZVoc8vU0IKY9YY7hSN5M91+Gdjdu/sqrCQcGbUH4k3CORMm
	Bor9YbdODHUO8Xe5rcXsuWoqvJnbAi80btbDeO7DbMA1irLE3b+tVhqavX2wiTAJ4vDNWM02+lE
	w9mDOxgcDaMhPJe8tuQTaIkqVtXyp5wBHtYW/imJqwCFDTuaM71HyoCUI9ylTmZs93guH27GYGD
	VZr2VeoUOBwWiR0PW9dX+m7pmg1g+LWYFciVGdI8oe3alPVMAeOcOBKRlCj1hj3g7u3tjEQ8OFK
	9ypwllWDlb6Y1VMwsDRFF9PRuGDn209MVm2/MwIQp1UIIOl37Plk6gZ/jixogs0mslnVfd6lb5C
	zKAo+pg3wXfrnsSBFB7K+tEOqbm7V2JgIZpscaCZPW3Bj4AXzeO7wzqBUBBVwevbWdiDc0p6CDe
	syJi2kBu+WcOAK8ld4RuHOZYqQeR1H4qCeKSn5u3CIHMwcdTb+POoMqQ==
X-Received: by 2002:a05:6102:f9a:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7ddc0019fe5mr6257063137.18.1798571645549;
        Tue, 29 Dec 2026 11:14:05 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7dd90171397sm582643137.1.2026.12.29.11.14.05
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 11:14:05 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so3049181c88.1
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 11:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798571644; x=1799176444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WppIX4jPuUtTDBgHMBaNC0HtBmms/oKhc1gBAeucEe8=;
        b=apJpMNffMM27qwKxLDIO+zoUL2WLUDyx/q7CLI11YzEsc9w/o898CDcuhhPeduZrmo
         KOr5xN1urLL0NjrrYgx3J2nOHc4dVjrGVPxutYhI5T/sLJgAEEfi42NRBHkAaZdzWdiG
         Z9EqTsAOjJXU70b1cN0V0L+znVWocpjruHK84=
X-Forwarded-Encrypted: i=1; AL+hErHdo1fQkGOlUAEirhou3R3zTk6cWTKYNyPN7sBNv/ztW0jtDhdpUU6cxZuCcg1rgNvKuNjXacpfH7emDQ==@vger.kernel.org
X-Received: by 2002:a05:7022:b198:10b0:1c8:9a66:c458 with SMTP id a92af1059eb24-1c9b7f9cd82mr20547625c88.16.1798571644357;
        Tue, 29 Dec 2026 11:14:04 -0800 (PST)
X-Received: by 2002:a05:7022:b198:10b0:1c8:9a66:c458 with SMTP id a92af1059eb24-1c9b7f9cd82mr20547602c88.16.1798571643661;
        Tue, 29 Dec 2026 11:14:03 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm92265987c88.14.2026.12.29.11.14.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 11:14:03 -0800 (PST)
Message-ID: <d31045cf-389e-42f3-b894-e2458e39ee64@broadcom.com>
Date: Tue, 29 Dec 2026 11:13:59 -0800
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
Subject: Re: [PATCH v2 2/2] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
To: Sander Speetjens <sander.speetjens@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
References: <20261119-hwmon-da9091-v2-0-d6c624272a9e@gmail.com>
 <20261119-hwmon-da9091-v2-2-d6c624272a9e@gmail.com>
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
In-Reply-To: <20261119-hwmon-da9091-v2-2-d6c624272a9e@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 11/19/2026 11:02 AM, Sander Speetjens wrote:
> Register the raspberrypi-pmic-hwmon platform device
> on BCM2712-based Raspberry Pi 5 systems,
> including the BCM2712 D0 revision.
> 
> Store the registered device in the firmware state
> and unregister it during driver removal
> to ensure proper resource cleanup.
> 
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>

Acked-by: Florian Fainelli <florian.fainelli@broadcom.com>

if we want to get this change through the hwmon tree, otherwise I am 
happy to take patch #1 through the Broadcom tree.
-- 
Florian

