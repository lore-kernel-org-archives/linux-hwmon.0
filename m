Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846825;
	b=gPTSH1a3WpHEGnPXa/IEeWPJXdpMy6SeKANwnyWdflk9LJ+RwTgrQ7F6UCxGGvkH+a9I
	 V6CAuhyfZT4NxP/VDvmTvmRJRUjRLirfyEL8VGH2UOZzNCxoC6aemH4IzBAGuyPXuiu83
	 MjY+H4hTXuOtFRHIy0/30En6jZ4U5uRxnoXg5u8h3S6B09FowvXuVHNKo7ue8mzXdP9GR
	 l6D0Sctrs8uHZNcRtxF8l2MQQDfuM3h6caHzrjL3US9k+5csSp/e6G5hz5wMg5M9vf9MB
	 5ZWSIm46KX+W46QkjyYXrFS2FjFQ4cvezFTEduHQxGe59zkYLhOswJ6msR8ea8ojOGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CtaUFXrxMWQBlo9s0Cn9P/4GbmyiES9ozcEApQ23yWg=;
	b=00J0e+s0aA7JNHLvPxfE0epPP1ILIHPkU0dICkEvNGn4wva1N2UuO7sIoAi6FK/2uI3i
	 lT+jYrnEvjSVFIiXH9/ln+7B+vu4fsBTYdsTtUkzoJ8ehJAdYpE17yVD/CuLqcUhbTrdI
	 JIZwGWXyXEJYMGI95dBV+hxYV8RHaTNvNQSFBVINA50DOCEGu6bsaMNZfGjomdIAjicoF
	 XfcqwmyUDaKqwc80J1oV4sT5YR8OJTvJxFRDeaYlAL6fpdEpn+zg/4yFJsFSwQPDCPCYv
	 jE7v2ZgYzOxKspoJVgsa2VGyP0/zPl5ZFbAdvsyBlny/W26G2WgPDkMaPWM8vWMW/vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rcqaRISR;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DFD606A33F
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 09:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94DFD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rcqaRISR
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so2907255e9.2
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 01:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846823; x=1798451623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CtaUFXrxMWQBlo9s0Cn9P/4GbmyiES9ozcEApQ23yWg=;
        b=rcqaRISRYcu1C6THTrWIOMlRRoS5P3AJ8bzeKn8wHQg9LH+7RtbLNR599EasUKWJhq
         d7tt2c3ijs3FkMnxURw2k0HAbLhjNiPOUXT7GSObtsmf8WKY6IWQ9zthRVC6ewQRUeut
         sGQtGYlOy9zYnGJP8ZnNn0+GHX0bUDfKt9yVDFz0g9DwlmRQp+czZTf3Xp3vM2XZisg8
         MSrI+0CQflarMaoKHLYzfdOc5qjfkUnaLS44TVBw+LxSrDfRDt5wQ/DulquooxR02jge
         2txCx+qBoSxB1kuvtGjU5qAcmoR3hWs15wVSNgHBqqCG+swKg2oo5E6Fg+fN3Bk/cmLf
         cmdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846823; x=1798451623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtaUFXrxMWQBlo9s0Cn9P/4GbmyiES9ozcEApQ23yWg=;
        b=gy5Ac1iyI+4Zxn1MJhVr+OShgyjzGhAenhNC3Ha4pKsdlx4ifacJTGE2EbVd1jPWth
         k/yWn1d25AAagxJU6t3atahAEeueoDG4OszxQOSbpi4fPjF+hix+isNv2u/rhEJVc+cC
         qd+3gNHJ3NDoMdm71hhvsatxju3zUpViOcz7PWE578ECH4ACthXjD5R9OE2NlpXmJeO4
         Qsr1AZ9OMy9+6G4c0+wV/L5qJsbCuaWoswuKRXdd7f5z1w9BtdY1vQ5p4E1R2U+kBlq1
         gLMeJiV9oqzKpwDAmSiRTXFdmwefExTCc/NxXPui+caDHPp2904A3an+JatOorpRGW4M
         q5cQ==
X-Gm-Message-State: AB4q+uFS9DMidH2ZvJUrdOygnlX2SBxH3r74PuoDrHarA/412LskeCJB
	KFMu4C6PSrxN+lwarJvtm+jEzDtz47RO6w/LwdNaiw+ejAQlhn+fgpbR
X-Gm-Gg: AZFdTZex0wXCE2UTKJ0u1FRYLo9JJtdjiguUpzUDJ8m9wgS5ztGxu+YKVvDBaRP32f4
	IpYkCPIUIvDD90yHscE6LtAWiWaJqpXHf12zgUzQctL2uwJUaeQmY1p1GDgOZBbULXRm54Jhn/w
	ZVvDYVEHURsFOSnnSVsxEGwaYeyEZ1JaGloFlKhMKLjdsydnj6pc03tQ8kYEonIhzFWCqQ0NENQ
	Ofj40apuLjxzdfOvRwJqV4NfyFtXKAFuPBwTVGgrUbLmV+rLoU9mnotPrPJY3XktwptAB077NDH
	LDYiZAwR4fIVl2M4NeLCsulo/5V75QrkwFOhHTIRqenMmeOMhBjLI/FrYKhX2FMcQxHTYTXQiSl
	Cokra/eWqbsOmaXOClsD5C0hsGR9swGgDfNt4+XrulEJbsh2x1P6CpSCeyj8FV9IXzf/x+h8+3D
	TwqQ2ZA6YGl/Y5P1ljxiNi6TBOcPwSgpHeX1ZtgixytFun3m/fzkCCxJIEfky7jX3AYIlAp23qp
	jg/9De5nle0gVJ6EO1ETTjX/PGC724VZUZVy1/Dxw6C79Z7SCD1T3vBCgXg/mSRKhYYISpe3P6r
	i2dxCrRGbdP63SAEd5yFfYD46bTAyaRNxnRsFR/SezBTT2mrxGNQzZlsOUf3ighfN6kLc/huuZP
	T5MrOIx6pDhyHmQpC62wQIxAiF0Nr3YU=
X-Received: by 2002:a05:600c:4ec6:b0:4bd:a1a6:70e1 with SMTP id 5b1f17b1804b1-4bdb254dc8amr123477775e9.12.1797846822732;
        Mon, 21 Dec 2026 01:53:42 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36873absm181685105e9.0.2026.12.21.01.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:53:42 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Tobias Weber <webertob@mnet-mail.de>
Subject: [PATCH 0/2] hwmon: (nct6683) Report the customer ID, add ASRock X670E Steel Legend
Date: Mon, 21 Dec 2026 09:53:39 +0000
Message-ID: <20261221095341.3244348-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The driver only binds on boards whose EC customer ID it knows, and it
only shows the ID when it is forced to load on a board it does not know.
Patch 1 logs the ID when the driver refuses to bind, with a hint about
force=1, and adds it to the EC firmware version message. When the driver
is forced to load on an unknown board, it also asks the user to report
the board and customer ID to linux-hwmon if the readings are correct.
I've put the list address in the message rather than "see MAINTAINERS";
I'm happy to change or drop that line if you prefer.

Here is what an unknown board shows, without and with force=1:

  nct6683 nct6683.2592: Unknown customer ID 0x1234, use force=1 to enable

  nct6683 nct6683.2592: Enabling support for unknown customer ID 0x1234
  nct6683 nct6683.2592: If the readings are correct, please report the board and customer ID to linux-hwmon@vger.kernel.org

Patch 2 adds the customer ID of the ASRock X670E Steel Legend (0x1632).
The board owner tested the readings with force=1. I'll send more IDs
as other users of the out-of-tree nct6687d driver report them.

This series is based on hwmon-next and depends on Tobias Weber's
"hwmon: (nct6683) Support ASRock X870 Taichi Creator" series, which adds
NCT6683_CUSTOMER_ID_ASROCK11:
https://lore.kernel.org/linux-hwmon/20261220193427.1011696-1-webertob@mnet-mail.de/
so the new ID is NCT6683_CUSTOMER_ID_ASROCK12.

I don't have the EC firmware build line for the X670E Steel Legend yet,
so I haven't added it to the board list in the documentation.

Tested in QEMU with an emulated NCT6683D/NCT6686D/NCT6687D (port I/O
replaced by an in-memory register file) on top of Tobias's series: with
customer ID 0x1632 the driver now binds without force=1, with an unknown
ID it logs the new message and does not bind, with an unknown ID and
force=1 it logs the report request, and on the other boards only the
firmware version message changes.

Darren Horrocks (2):
  hwmon: (nct6683) Report the EC customer ID
  hwmon: (nct6683) Add customer IDs for more boards

 drivers/hwmon/nct6683.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)


base-commit: cc857992480e1d4a9a945bbdcc3c63770cac488e
prerequisite-patch-id: cf29dc90c62ce1f0f05b45f4e0fac240d924fc0a
prerequisite-patch-id: 713f6ccf74fdb5ca19341223a30884d6317e11ad
-- 
2.53.0

