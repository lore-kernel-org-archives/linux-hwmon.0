Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602331;
	b=dtYxgsZsdGhK2vCjrOldcYDN3Zn0vQC+j2N9XXnYKLd+K5D6f6/oSQ0aXONuzHoXMHMe
	 8/m6AbCe3YJvI0W/IRi5YMQnvOZE6MRYSofXZZNM48rP7ezwptmsoXxT3Nkk5IhKqCrPl
	 kz+MxnEzgew/qwZYWP/R4Q+8iwL3zQDKsM3OA3w0dYPvUFezooKpa+A2+j/E/ZIhiE8U5
	 ysv+v62iAG8ZvJVQVG3woZKk2VpXoqeuM+dg8fFRg4Ijvz7Sk8ZI1FhGu2loayPx1RRSN
	 PalBGuJvk6OKNAZFWUWYqznE3kRUqAtIoRCHqFedGYZR53xxXFyTbI9TEptjOw7asgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IUAIZ3oE4KNFkGHLgNjaoIWG6p31oNFHffPOVtlIfvo=;
	b=QQ1NFZeCg6ew2CKtLcfV7uMdfddjWKYxMZYrYqDv4c4rHnT3uMRY6ho6q+Qju4h7p6Py
	 kak7igNPRodOqMf8GraMrCPtFNWIAwVowjjdIKy0aqfpQGK5owBgvlbiqrKhZM85/0ZAn
	 Roxw4SvseZu6iqYKnGJEoRXOCJKdlt6VfuNUw0Ju6A0/X293mQLq86GByrZACJqxDxaJv
	 6zyQgnJT6g2w1bP1Bnibwp0/slIKZBDn/FcAQ2wVqU2QATwlMTMD/trnScuw42P0ZrwDK
	 uva+LtRx3LlMsSF9QAbSxLp5MHjsbf0gNPJ7ZtjBKvlO9+EXtvOXYrIM4C0TN0ogRXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOZF89O4;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00BB606A32E
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 13:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00BB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOZF89O4
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1087220a91.0
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 05:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602330; x=1798207130; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IUAIZ3oE4KNFkGHLgNjaoIWG6p31oNFHffPOVtlIfvo=;
        b=XOZF89O4MXWwyBuWYsU2woVDPrU779nri+Ean+mab2uTQzTbV4E1CfHJ5yj2pKbRE8
         NThhoElNFbAIhj+y+8DADohw+rBUqHUZe2updd0S8X+ZZFTjYkqaTEer5na2jM+XepA6
         ImIHNCWNeP8n8aKP0v8TMqgC36wBlF+wDbVrL5+BfobJewkMcqnGivzP5K6vk9DaxKCO
         VZrXKTzlVjbeU+uKzIjC2uTqldo1BK15pJU4eEtjO6a3V7vTGBtwLDaButyj0A32QalT
         MweLgXNXhlepzz/i2pTebC22YMlHknpbRCXiHf3RzlX2gnDqQyf9CY0pdmhdj+sfbELW
         KOkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602330; x=1798207130;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IUAIZ3oE4KNFkGHLgNjaoIWG6p31oNFHffPOVtlIfvo=;
        b=FTadPFEoEQrigOFGcTXPDDc9Qx4cBdlCJ0/XxUEslrUSe6oP/tHSGEzXxyZ72Axjj9
         zgEbMYe9F1mSZEyWUvB5h7XuZ5UDPj0TFmUNCJxkc5UiSmrVySxCbvOmrJ7IoGX0pPbX
         a4M50f6nQYcDYPhze/78sHEJjqhLzG3m/sXYqgQfZJdM7Nkinwyxz6bLqY3nv/YFjeUR
         o8oUZLYDTBwAFTjPO1RMDrqp6gPrMxdajAeTtGAEvP/BvKkmdpvDvZknHKfkWqKxPCN3
         v7LhCIEPxgACCyqJhD9bZNcf9YpJ+8RvTT0hfZVsOitP7auxNVrclM74xgW2CcT19iCP
         suVg==
X-Forwarded-Encrypted: i=1; AL+hErEHqXUAo4Wf2OjmHdWNRMVXJbjsBnxdnmCVLHjJfgdNkwLKn8sdqG14OzNI4piG9Ivn80FrFaRO3lwjWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFo3n0y8TY+tOt0S4Q1gSyBjUHPIfyPNDMeCnLTOQwH5z1TQkOQ
	QPKllzwYEc10bPi44paRPYuu27b8SrfMpHf1Ic4rpuyuhGgGap7kyCbe
X-Gm-Gg: AZFdTZfrRGl41K97mWGvZFBJvF+vhcFHxFERXE37IyukPsdQNxqGPwKmaKLqhkn7YwW
	NNzFRLGu5s7/ONfcnXZrikpNrBomHj7bhO/ja15zr/bM2gOFfpNR6tj7EetPT/gO/hq3OY4cb4x
	9pHRojiI4xnHASrtRZbAQj9bj03M1esvr/wjBQIrc0FJwj3XHJGzCV/JKw+xD7Z1fxudX1nC5Oc
	BbsWOMQB3PYoIMZslIKsa6MraTTCoaXZmRkv8pGTZ/3hyx0lmLSzkPkN/URFDFw3DTl7ldr3Szs
	JWJbD8JnTO1x03WBBRtgZg8m5oFykIOiuEoEg57u1UuBecWVekGd7NeI0bxti1fn5Q+qUJuWQnn
	lN2QabZHHRGtE+L0gcSGaYwqZAzrhK5MDgfzJWJURDciVPTeT2wG3I3HaihGEZNcVPUIIsvTa/E
	JSMfqUQ6vPVROF8WoTQBMSdtO1iVLt6cEusXg9qOKg6FOx0WqgHDPxRDxAXPIXGlsm4sLjHzbRJ
	r0XADvompCA77QTW4kbcNho0OS1jKkjRZQF6W2AV1NIQCW8JKozakp3Ew/MPEF5Pqt8z2UBN+81
	5CjWL2WmetQ361MYlu05iEubkkqF2++ntKB+SmLXxVDZHDHWDU+SYP9caiSipEG6qBkqe/bDznb
	sikf3Wue2pftoOo/j
X-Received: by 2002:a17:90b:5886:b0:3b9:4d63:6c12 with SMTP id 98e67ed59e1d1-3b97016cd4emr4275895a91.29.1797602329857;
        Fri, 18 Dec 2026 05:58:49 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:832e:fb63:f8f5:763d:2867])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm11435659b3a.21.2026.12.18.05.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:58:49 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: ston.jia@outlook.com
Cc: derekjohn.clark@gmail.com,
	hansg@kernel.org,
	i@rong.moe,
	ilpo.jarvinen@linux.intel.com,
	linux-hwmon@vger.kernel.org,
	mpearson-lenovo@squebb.ca,
	platform-driver-x86@vger.kernel.org,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
Date: Fri, 18 Dec 2026 19:28:23 +0530
Message-ID: <20261218135823.1832099-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179757393008.187073.10858116710642468145@outlook.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Ston,

Thanks for researching. Moving LenovoLegionLinux onto the
mainline drivers would be great.

Rong answered a very similar design question on 16 December, in
reply to my mail:

  https://lore.kernel.org/all/0cc77016c10761c7c007507eaf996df4b8a6a669.camel@rong.moe/

I'm working on that series now, read-only first, on top of Rong's
PWM series:

  https://lore.kernel.org/all/20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe/

For fan full speed, Vladyslav has a patch that exposes it through
pwm1_enable, the same way you describe:

 https://lore.kernel.org/all/20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com/

On the write path, this is what I found in the BMOF of R3CN44WW and
the AML of R3CN44WW and LZCN32WW. Method 5 and 6 are the other way
round from your mail, so it may be worth checking on your firmware:

- method 5 is Fan_Get_Table (read) and method 6 is Fan_Set_Table
  (write). Method 5 also writes a default table to the EC if none
  is stored yet;
- the mode is byte 0 of the payload. SFAN accepts 1, 2, 3, 0xFF
  (custom) and 0xE0 (extreme), and has no branch for any other
  value.

Thanks also for the warning about level indices. That will matter
when write support comes.

Thanks,
Punnay
