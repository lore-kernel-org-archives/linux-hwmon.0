Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667277;
	b=h6fliEdvfbM73TK/Ad3Z3UK+Ll542no6Gk++UyNV/wJcFYjQ5Z93Q22UBVRheKLYuD69
	 x/FLvlpD8luE2e4m/Wq8bFrj1YkZuliiA+t+aMdG/Vn41sk2SgRkcyXGlirZbdIANaIvP
	 2hFtZPIZFPW0NeDHzFNOjGeh99W5H8LwSqlxFG7lwxCj/gDDtpj10AlPQUgCLIBSWIcHd
	 0fD1zvUaUZj8RlBQvmuGXhCQ4IH5m7pZiX14uBL9euHIFlEd3qp7zvxJ8LEP+eqBPTI5j
	 tGlT/RoO89DHj+qzLMSvqyBwI8RcRTdYymk07m/UfZbN6cFosZnOCFv1FbuQiFC+eMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667277;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Dnzs2260NrbL8sHI8/EW0hhOqclD+3JjBRA8BBDaTMA=;
	b=xSkNBOS/lUV3XzgXOJn95LqWfGngvUayA1OOgUEI+bkKmxk6RVaot8rnDBLM8VB0R402
	 CJ2tTXQ3uVa/UuH074eXj8G9r3oCxJpOqMMr4W1ky6RQUvLtwvrJLiATic2exiGhrUIhi
	 JqAyZa5ew/5JJ8wA254LZUFYKz2E/ZXuwHbG8vXcHYG8d7P/3hQHAuqlwwxSz0CzBqQOZ
	 hN9JQANtvze1jmAHlMWvBgesCqpKhZfJVJQl1Ov5SKvKh3YtrUWvdME9EflH3Gbn0fZCb
	 ZAzCplL4PSUeObj0RFCFwz6x7pduoQHlJrBTOJgCwsK9CrLhbdzyvb/XJXOavPQWK2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UHq3awHc;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA536606A333
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 18:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA536606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UHq3awHc
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so2408902a91.0
        for <linux-hwmon@vger.kernel.org>; Mon, 07 Dec 2026 10:14:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667276; x=1797272076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dnzs2260NrbL8sHI8/EW0hhOqclD+3JjBRA8BBDaTMA=;
        b=yYf95EeLPA6mI6rg5qUN10m78/F0F7jaKK9nR3yox6G7/zQhx9Dx8uZ+Dw44ulMAcG
         ttFaN52fyLVR6J+dN0zrJGcYvpSki2cnnwh222DjOv03qviGXDU9YPIk0X/+0szE5k1p
         53XJjxz1gyUqxdlMXsCR0xXs3hqwcv973PrRv57cOuqqEytHm50S7bALDg859yb2dspB
         mP2Fd4lAY0KC0imuXM8Ihh7dE9PMlZbr+A2Kd6Ryf7tlMPD2/5cTlcYPo+CW+Vvp2LEP
         FJeqIiUA8UOeDRxlN7TxC2GcHzTrHrieo/XbJn9+uMRbNAgjM+4MFvtFJdzyg0l5QOc1
         8VMg==
X-Forwarded-Encrypted: i=1; AL+hErH1cfQZx4T/31mU48nik9CtjOmkpqoQvDk4LGYRJM4xNmhLx6PpjbxylI0nF8DPPf1iNNASi5d2tw9Lfw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0g2dcc7ZkbmpVtMXK5Se2fMZW78tlcy19w9vZgCyzFkbYg4J+
	tOh3Fif/hY39QHtdLcI/lcMsD+E9Z31MGeJa+UzOdXY0NjJCLW4prS4GtO7bPR9s7PfJK74zVXm
	FflaeBfQAupSZHkVsKJ/42CTo0wTy7xbE2i73WPcdBN0XKnQFXGx7xgkRaaZdcFRYPiOs2k6ATn
	Syi3UQPLFHYeYx11fx04likTiRluYQJ2hHhvh/W39gTed2l+XBmNB+bnxEe4MErOtpJ+bsSrJpT
	3ZHp2zWZaf2F2WNNWwmpss=
X-Gm-Gg: AZFdTZclwpbPHQWMuRaexZMNKZRn2ByU/m2jUR/OEjPIvflB5tVVKKZF0xfz3l6HWLG
	5bfayBEyL/GyCwmkA7BRKe7lugY/37atlcXl0VgsyXq0CzMi0W49cHl6ON3jUXRF98K1EG7eXeR
	9zCTgYbI9Pipyn20tYTMLKz8uJcfsv0nZF2cHq5dujB/T0vE4QgLGDKOervSUmNteErhbw24adB
	7UOwl26uq4xyF7cKdtH/2PmZed1meJHkAxginFiLIMzwqkeIGFS8mQTbY79J3Nx6AsmGieTXsPu
	h8kvz2xDzDIp0+hrTOuncTAMrES+us5LajrJZk4Ql22eQMVXr9gmHtPvP5DbBb14ujJ9t7gn7xZ
	7kL7O0vJGHbrwO5icZuNpvMGpwI/vq3W04fVlp4k80hX3kRhzs+vp7NC27ec7SxxPm+6aMmK4bx
	dflpkL5qKW3VZKFetOv4+/u3k+JpNmI6yfkdVH5EPb
X-Received: by 2002:a17:90b:4a06:b0:3a4:77b8:1770 with SMTP id 98e67ed59e1d1-3b5e063ee0emr10833860a91.15.1796667275780;
        Mon, 07 Dec 2026 10:14:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e4c19adsm9339a91.2.2026.12.07.10.14.35
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:14:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so5190554a91.0
        for <linux-hwmon@vger.kernel.org>; Mon, 07 Dec 2026 10:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667274; x=1797272074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dnzs2260NrbL8sHI8/EW0hhOqclD+3JjBRA8BBDaTMA=;
        b=UHq3awHcIZKEGi+zOzgG2cZYDam/NkdXrCiCsPaymiQCS/4sj4mEnwaqG3OxFmKwHw
         ed75pmfqdMyc9VSg15o+ydqQBlJonT/iEhvYYAQomYhBgdq3M0fB3Ak6j6IvFhg3hjCa
         gAEBqJ4GqFxehF5OASS+ccPx2OPJ2mOTPZekQ=
X-Forwarded-Encrypted: i=1; AL+hErE4GGYH/VKYnmurgtU7PbHPQW+eQBz2nSG3qCPjYvlTMbJX4xaIzubo3Y4kGPZkaXkY+QluOaQu9os3NQ==@vger.kernel.org
X-Received: by 2002:a17:90b:4ac3:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b5e06a46b0mr10850651a91.52.1796667273831;
        Mon, 07 Dec 2026 10:14:33 -0800 (PST)
X-Received: by 2002:a17:90b:4ac3:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b5e06a46b0mr10850641a91.52.1796667273383;
        Mon, 07 Dec 2026 10:14:33 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm357597a91.11.2026.12.07.10.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:14:32 -0800 (PST)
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
Subject: Re: [PATCH v7 2/3] firmware: raspberrypi: Register PMIC hwmon driver on Pi 5
Date: Mon,  7 Dec 2026 10:14:31 -0800
Message-ID: <20261207181431.768214-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201-hwmon-da9091-v7-2-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com> <20261201-hwmon-da9091-v7-2-cfe7a426f645@gmail.com>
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

On Tue, 01 Dec 2026 20:40:52 +0100, Sander Speetjens <sander.speetjens@gmail.com> wrote:
> Register the raspberrypi-pmic-hwmon platform device
> on BCM2712-based Raspberry Pi 5 systems,
> including the BCM2712 D0 revision.
> 
> Store the registered device in the firmware state
> and unregister it during driver removal
> to ensure proper resource cleanup.
> 
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/next, thanks!
--
Florian
