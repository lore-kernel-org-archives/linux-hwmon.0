Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413410;
	b=3twsDZw9U3jkWO+VU1yQy/SEMqhfGpzVD4O+hitqhatdTY/KLxWxQhDpbscTIDlCewie
	 GsKLijqa7lM7xUiDYsTWWXLaTIBnc+vSlVuM+T/4OkY7Oo6UL3nZ1fk/7nuiG8xhJryRo
	 pXkaA4HHavaAiYwQiuBdVTC+eDaSSQoKn4/VGnEXTXOSjQzH49M78uIebg6Vu1RK5hPxT
	 +buozN9IIkesbriIxJTNbuLtRZGQiKS6N0i06yZCyCFA81H1lvwwxzXNSw+aWVHB/NWo4
	 mM+IoNoIeU9bzoQzdW1pby+uKHjWYVT8So1VR7L3WeWPeGNHrqDBXYGOaw9S+dPGvQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
	b=hrE2JudJd9bRtljlk/x0H5qsEb3H2p98P+SjO2q7karJeK67PxLDlUcuRgV253zGNVHv
	 IkZ/5+xVlphLExL4B5ap9A7xcZSxr5xBekqO3iWO6iO29SqzXdr4IR5cgqYR44E9a23Fz
	 NJBhi3bLGtAtNB1dJ+nBLFOAG8J3ReE9kGoal4bZBxV8QiTevHnJ245tToyqXiWGRiCxB
	 Oyr0rLbch+ovud4yjU80Vw91HfDhE/Vay7k4vxUrfH3g8PlU9uYtSIfYzhtev8RSmWZZE
	 UGDLCyy8AihIras+dOhxcxG+LZ8mrNvGeqTexQU77V+htwo+g3/3pBjc9ye0SZWE+Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66280606A6A1
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 19:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66280606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf7625cso1628981eec.0
        for <linux-hwmon@vger.kernel.org>; Fri, 04 Dec 2026 11:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413409; x=1797018209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=ithMdBLgBAR3TF9o6KXo6ZfgtMjr9gj0xsWHYBY9Fkwxf+mVTl2hbcoGhdKzamaMSY
         Iakq7YeDiSXgcngW3CNyTrBB7EnCI5V4ku55sNfdenT2H0TWJSIOkHYjW2VTWX8zRBbm
         /oS58sOTe3SKoBMbqfZLwektO6Vng0OweXkn5wRp0ajPF6ohpG57NrfthvV3ETfWDbrs
         gAG/Trq9IMYyaomsNsqs/PhnidepmC5os5RFAkbEW8+bAjWfGq+4OjfHrVcxXkEEsPaR
         KABM7HqoqigdYMXHJ/gDHZDHiBwSVyV4SpUrqie52wmzEV5VykqeS/mFY49Stec8Uavk
         7DRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413409; x=1797018209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=rfr791/K9TRqmtAKXPmJHOEeiho/0kqAN9Llfail3JHo/b55Jq7bruIgVBp2z1qVJK
         7/O2ZtvzekcyZJEs9kz1/taSdXZc4Iu78KkQdtFVos73W92r8v5h1MRZ8/8weivcpjSh
         SanH0wBo9KLcwt+unF+RPBVV9sqiXa//+pZyEm3DB57rQR8d7yl8uzBb27pRh9t51fDU
         +ZXmR5K0ukexnkcO+ssnRvzhpHIXeRTnzaXmViBCri45a34u/GbidqvKfaNAYSyIdZa0
         iPQgZ4KwlrFxuVzfqK37xmQ1Ri2+GSzFK1xRdy5cp2j84UzxYEw8I16NaB97VVuJrDx1
         NQOQ==
X-Forwarded-Encrypted: i=1; AL+hErFbMXrGU0Cfchckh2EfjQI6RETh8mF37oT/cKYSKiwugvi/cKQ5IuFSQHJ7yXJI6tK3Tcs2m9o7Vp8z0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5N8zSSUAA3AfL+aW3m1UTLbO/RkfdZsy5VkV/jZSIZfe7oCjw
	DegWFdm++bQTMHz4JOFJjO85qhGbEvr9uMFi7a2bfvEYLuUJicXjitU=
X-Gm-Gg: AZFdTZd3l+rak1E9zO9lEHRjVJxMT4pMeSI+RCCPWe5DlLegSI80rckYhPWO4DLRYdE
	BrwJ4WsrFg6RNIbJVepvOJ7q8MemdP+ceYZ0O36Q9gjvm1amLZnIYcTEIjZRhhqd/S3+gmL70bJ
	ifd2ayOkCmbOrFzc5NKSa9Cyi1aZIsP3uKSTtfV5da8luwR78Pm6L2floaBHq//UYHbRxbe0l78
	xnWqalBvf1LCwnFttkdIeZ3mqsjqLP0fM41I7on7GtaFZVdPhMyyee1eQoLiBARLcRiRgDXd44U
	806OftfeMuxDkMb7RYuCZW2PaHAPwsBIFBUn4GnzcQUyOO+VmRwcGowwYr+8rtK35rax2thn6ML
	sffeOxIsCoAU9AC9lkAywInBonwsESi3AXQzfm4yIvK5GmfYQNsd6jFszoh80qOnF52+x1tIVnn
	paZib3Q1VpYs1JbiDyfaxETi5qejdyChlsV5nfWoGVbTBB93aaIpTJ7mUEZ9zW4MKyphAUHFAI5
	Ao0LzTCapcYbQLi6f/XR9FA5jWF9svHyGyfKGjy+ziJfsUwDKiFb7THefE7oaPMzC6MUwROL0Qt
	q5WRIxrmEbh6VE7ycP8ha4cdvX9+zci5wwu6ejA/ew6RStLk5votGncSgEYHMA==
X-Received: by 2002:a05:7300:dc14:b0:386:d917:8d8a with SMTP id 5a478bee46e88-3875219719emr3538675eec.27.1796413409302;
        Fri, 04 Dec 2026 11:43:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm15679300eec.18.2026.12.04.11.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:43:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 14/14] mfd/macsmc: add ioctl to access smc keys
Date: Fri,  4 Dec 2026 14:43:13 -0500
Message-ID: <20261204194313.2874-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
References: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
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

> This needs a key whitelist too, AS has read-sensitive keys.

If thats the case, i will just disable reading for AS, or if you can provide
the keys that are read-sensitive i can add a whitelist.

