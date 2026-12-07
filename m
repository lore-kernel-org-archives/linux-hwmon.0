Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667251;
	b=0B85wTYKpHBtHHc1q3Am3jkbUNcu97BJoacvyL2sKwVmpKMCn5xxxkvnphJa3aiEM0xX
	 5rjNyaduvYH4JBBy4q/df5oG+Y930rUr/wgqe+G4hYafxa8160YP38+PcsMehhhNcYVTE
	 hMPq/YzygtH4GW8Rq336RGUe77JiGzMkGHJ2gzX3MLPTA5QiBVXVuebxiNznZ2fepj3UC
	 9CEkKN67MAdc2X48I9UeuwAcwm5V7WLrUSUUKmu/58qv83BA4WJpkdMoOL0l/rImGSISS
	 fRPZLeU5CgKoS+41BWioilW4RjTIK5GgRrTQlwb2VHxuH8MDOKyUXI8etRyxaBU91mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667251;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ZDQnxPemskPrcVuaeF0V+fxjoWBdrX7sdz6CEzYNXl4=;
	b=ID8KcMruTuEwYaJ7wI4nIUR0O2GqpT/yH6OsaxZ9dUg8lVnQGMewyY6LWO1+Gn2Hd0uP
	 heGdwHQPrqryhCCceqjrUNYucSPho+bHx+ecafvjzbBlgKgTfUtCcxuo20x+WYjyfQkeR
	 opLdr11JVSMs0eZg/YwhKAXOPrh3iW8f1ub6qYlXvJi0mk92IIKW20l9BpK7YKvMw0Lyt
	 uDZlI6rnneFyge+BM5hbx+LLwYNFI94aaLYiWJq594xCRMa97pVLVZFCgfhOS5uHK9TGU
	 k8CgSnsI8NvqHbXc1WyjqIxy1vGdb3bSd+44uE3sCNJT5jarHnSgJ0JjGePAZvstsmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=X24B73qe;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80761606A31D
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 18:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80761606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=X24B73qe
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so2082189a91.0
        for <linux-hwmon@vger.kernel.org>; Mon, 07 Dec 2026 10:14:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667251; x=1797272051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZDQnxPemskPrcVuaeF0V+fxjoWBdrX7sdz6CEzYNXl4=;
        b=Ntnltgx6E8ntMzJGPIJrc8QhaBe4lbObzA5QPBL6CmhKryiwijCm8xzQRZMTu5vQLc
         /tFELGIZUVDKqbqYY2MMtUeViEZTMH3I9saOjbVMDiQ8+7g7O1bGJbmPSZADajcbpXdn
         L5oJDicRe0rAoYIeLU0aUw8CWngsfPJRUFuopPBwGxGnkc4uSCDJfEo5+2HuDemRJzDO
         OsFzZetoXxzobT2zfxyK8z5U9iyJ5Faa85hB4y10Z3Bx2XKopBrjUHH0z5Su7veZv62l
         0V+owVR7JXJUpN/yjLc8DzQ215NaQt09em3M/fcGg1dJ7fsXxqBRzZAANo+mK/6dKUkF
         N56g==
X-Forwarded-Encrypted: i=1; AL+hErFdBdvBXwrlP8Xm2dmX4RRKmpcSuTBzHoTvaIT0rGzBMDQn2iT2GY46lMUfWGX5h0dcGWrZzNejyePnEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRN1IF/M42jnkGImj8PIsSe98JhzvwGwdbfEiMX+EFJNPLi2y0
	lMuzi04XMt0nSi8HT8VVZ3O4fyQclrzjgfVr/rGXt/gsckcy0t2hwo+/hPgvZRePKwfJW50ys5Z
	qzXGeovZGyZv29BqNnCYitP1wRMpBAUL8qYS8YqwUVP7FdzfgI4nyIKl4wj0oESlVDgawZKS3ja
	uD8bSOu/BN7Nm6wP3RKCFP8xOlrhgfyHZwZsVqJEMFyWTcC/5DNcqSjgi2Fi+2b30CArsYKFK+2
	Ot2gYe1Nal86OtSSDmVSKM=
X-Gm-Gg: AZFdTZcOtfme3qv/QDjUhC1M6m/xpa+Td8t2K+89cAjEfO5TOm4mVkJmcUhiVK1ySb3
	9/LPEqsXamC9ck1SnXFf5NfgR8nH4jL4KdGTUdhZwZWeyWqiU8UILf++veQN3eLTuLvI9ZORywc
	uN395mloSrj5c5qNSP8Cdw9pJnRILB08rDiUhAPOqGfGvrQizhcaRohX2Cxe2CQiTnlmMTrLGh+
	yDAENtMtz29jB9qxlMexw8YF8qsITJY2KSKh6EXvEWZ4Muyq+nCMKgGWclX5/OA5pGbNJIft8Ss
	T4kQ/utlhVw9fiFZMRE7E8rQAcHzAYkKZDjOCU/VdqKMl7CDzvDTcSu+TIY9A/Mnbd01tKYaLYN
	WksQUj2MITLwqJe72ukD7zVoyyZ0tYk+7HJ4TTZJaluhK9lNUBsXmVsWRaI1qBfu2bB1TvC3o2n
	B1YTrNDWp57ykbw/fbCIaoHMoDzI0isHfyEKYS53Hw
X-Received: by 2002:a17:90b:1d03:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b5e06a49ddmr11198720a91.62.1796667250747;
        Mon, 07 Dec 2026 10:14:10 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd267b1sm142733a91.4.2026.12.07.10.14.10
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:14:10 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso2705796a91.0
        for <linux-hwmon@vger.kernel.org>; Mon, 07 Dec 2026 10:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667249; x=1797272049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZDQnxPemskPrcVuaeF0V+fxjoWBdrX7sdz6CEzYNXl4=;
        b=X24B73qe+5uIqX5obJqdVw3Xkvjl69PSLu3Cjijb2ZNmGpLq8SKP2vLtw002BBwKjV
         n9jG6hWeUeRQM9EnsK317nFlh8eAn/w6cqR6A/jJAdCh0/6l+xB16kiqID5CD+D59OrA
         T+8bTRL+/7sV6n67EtsYtqjEWQUYnO/ijyjR4=
X-Forwarded-Encrypted: i=1; AL+hErEvR9VIGny0GP2aEZyEz7oXf6oPIzP4wYXulXO0ylNnsSaoPqRQEI6MHEuHeq7X8krW2xSmV3MIgmEPvw==@vger.kernel.org
X-Received: by 2002:a17:90b:1641:b0:3b3:b8f1:f152 with SMTP id 98e67ed59e1d1-3b5e054945fmr10001136a91.2.1796667249148;
        Mon, 07 Dec 2026 10:14:09 -0800 (PST)
X-Received: by 2002:a17:90b:1641:b0:3b3:b8f1:f152 with SMTP id 98e67ed59e1d1-3b5e054945fmr10001114a91.2.1796667248661;
        Mon, 07 Dec 2026 10:14:08 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf4e21sm314111a91.17.2026.12.07.10.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:14:07 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Sander Speetjens <sander.speetjens@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v7 1/3] soc: bcm2835: raspberrypi-firmware: Add PMIC ADC property tag
Date: Mon,  7 Dec 2026 10:14:05 -0800
Message-ID: <20261207181405.768090-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201-hwmon-da9091-v7-1-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com> <20261201-hwmon-da9091-v7-1-cfe7a426f645@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Tue, 01 Dec 2026 20:40:51 +0100, Sander Speetjens <sander.speetjens@gmail.com> wrote:
> Add RPI_FIRMWARE_GET_PMIC_ADC (0x0003009f) to the firmware property
> tag enum.
> 
> Recent Raspberry Pi firmware exposes a structured mailbox property
> that returns PMIC ADC readings (voltages, currents and temperatures)
> in binary form[1]. This is required by the upcoming hwmon driver for the
> DA9091 PMIC on Raspberry Pi 5.
> 
> [1] https://forums.raspberrypi.com/viewtopic.php?p=2391319
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/next, thanks!
--
Florian
