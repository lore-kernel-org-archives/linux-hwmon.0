Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014486;
	b=LYftX7K9ggRKG6J5OU+dIXCJROcp7GlWOEF8F1UuIssqUHT016Fs/eceyNlmsmdrQxDs
	 iVlfHnlwzD8cpruMnMMeGYxVgft7pXipafyhTDPgReb41utTr3wyMZLAK4Z1WKoMv6wnA
	 tXpMpR3TmxzmDRUFgN1mjHubp6V/HI2prK0gjObncaZ01HiattLYpLJ73Bf4AJbGBCrbP
	 I9+dgMXYuZE7M/aGDk87qSWK9HKDmdklySaySmZx8n/obpwqqy3R5fOtinxj88OxNcisN
	 ZRrUuTDSDhgfDq4Qdh3114iVi16TWuUdTgHCDghc/Wa8kkRZdRzuGZFYFjFqSLri3ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=qjCxVyHvShztq4oQTigJQsqh6iXKWm5S772LL52gXaU=;
	b=0zPDCyt/Kc1FDyOIG/wBgvll71jxiRrdBXPDpbTIuJ4bM7hZn9m2cg8nn1KuJdS+nNyj
	 bfSBv9yEMQaul9AiNgsWXTMFRgEZJaSJ7GezlsRCHnYEIDN+KnFt+oUviWFr9/m48Y7MY
	 SJl1Krf2qLng9gt52K7VVobWeWcJ9bqX7IM8oX8i1IXbqcVghASPYyIEVoxVNgPlpJrZV
	 rzsrITJ4vAHG32+IxpzhosQvY3bmQAbQyrmQn4q0hy2bXq76tcQsUKkDOywRjOiAXKh81
	 IbdU7+3M1JPKE+TEESUMwjkYhHqSg7uGOYimxxz7RL2ACoZvh+7rDzQKuufd40DbYVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0Gky+97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D5C606A685
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 08:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D5C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0Gky+97
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so1705431a12.2
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 00:28:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798014484; cv=none;
        d=google.com; s=arc-20260327;
        b=Cpl9Z1mbFWaMd1HUy4onOp+/TSzE+1En/tJpSf5+BbpQXtNdeK5LmMZV+9rP7s0esg
         lTXA4ZhdopzEfZDN71aEUwa66ofmJQJz7j6jOJpoTOSjJpvFPU8YjKkROceKpidLJqlM
         i2KdjXzUVsEqdBWcVVRbBJHDcoiEHw25xiFxO/0/utlnQmVHUVWWGLtSgiqw9H2+wEen
         emqP0puwkqAB4lMnAmG3nkkSkZsxQFS+VzaXwbpZ0M5WFWdlpoUr9gCJKPcBVnqyiwbE
         e8zUsc8HnskRX6q72A93jT8WfPyGJdI+xNejjF/ppjb26P5cS3GNrRhGs3TjRW4glbuA
         cA2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qjCxVyHvShztq4oQTigJQsqh6iXKWm5S772LL52gXaU=;
        fh=zHr9PxgkFecv63ASzte2TIL9gqTzsjB5P/pTnVAyDiQ=;
        b=RaQmwptKy9beRA5f/PjIRMA4AxpeJvsp1fhCtqKh+p1nLIETTdyN44NIiSsiBP8cne
         2GwzL6OXai7qYwG/lkTmPbqu0UziSoWZqnCdr3dbRqcq1eeNWWeUqX5A5wppb+wf+gDQ
         K86g+h2q0JNTQRi5yIwg5IIiLXwNq+KGe03R9eRAkEsZEckUd4atKQtbEzc1DGME7fWh
         LDGom+e1NCfjjpDpIZR1qbedflr6ZcQZoiS18UpWv1AR1LgGUEIOmysD+hockzA2u2zT
         REo/8/99nYBSDMv85RrlF4SMQBBx8kYzQxfbdyjTbGCZzqsnfxXi7J+qgQsCmGi/E2Aq
         lsQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014484; x=1798619284; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qjCxVyHvShztq4oQTigJQsqh6iXKWm5S772LL52gXaU=;
        b=S0Gky+97hMa294pwHMbjI4wplXHilbPEaty0zlcHVgFW9em0ozxdxo8CiuXIYSvJba
         EB0/rGN9/BDI3RE7Y7MCx3XJt8Q9BVYnye6URjipXUblnW1Cau08RTvWMyaJ9QOFUWeR
         OG5LljZGNWk3Dg3iHLPtI4Rlio4gS078OS5+JSjrPtyznEG/+MflZPWVDZM7FK44gcM3
         lUa1+7lb42DW4Bf280IgcFsEleFMsR0otuzc0PkZCCM8uSbLxJ3iySKC+Kt6e4Eny40I
         h6q1oFobaCo0m0lJEgn9IlKShGy4Uzdcx2IzK+8UKMi8ldYWqPk+CFoCzBwU6eYIePJW
         +Gnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014484; x=1798619284;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qjCxVyHvShztq4oQTigJQsqh6iXKWm5S772LL52gXaU=;
        b=v1LDqXizpBvzjBLrKHpEL974M4BfTnrZwhJ0z6KFeBYgzys5tUVEh3J07Pw4graFSF
         XpOXJxXMLL49ScnbQMqWG/UeRkzbFAb2E0FDP30otHQZ/avljgiNPi3vLjcBcXVa4KMZ
         u0hw6saWnWQIzLhcpUrditgcK3bvj5VeEtbKpVswvDgnsGTy24jNF47HxM6w6QK9F5ul
         DmM0psCTuK2A/mkXTnq2xEidLAbkao1TS1P5Pifh5o1VoRjcSGss2AAIIVE/cItibFVW
         RHZz/PUuhh80UzYpZn34wHAtYI9hzhP3COo/zHao4xRX14bQl0xqQSIeOvmsOi4iqNtY
         WkPA==
X-Gm-Message-State: AB4q+uFm/TrVGw0Qgbul3Mi1OKA9QsQzxwOF9MHc7wrvTICNbKfVPjjf
	DRflPX41ux5L0N6bVR306E7CamjJlyjdIxeN8eUAtq85fMfRL4c6pSWEyqEzq8Cb4CR9bVnkNCU
	IuP9/vyg5fgKeJ8H1chH6tNQrf6iQpTNaGYoSNXs=
X-Gm-Gg: AZFdTZf7BuUotmugaotekw4SsckNkDAXJK72q6AddSsGc5SeQaHxWmRyyjWn9ohj37J
	iDC092cWj+hjHsuH2wczyPzLbdrVaP433bHK2Zu/H+xEZ4yO/7l9y0gDlsS6GKRse8G7qPhmm7n
	4+ZWXeEanhI3L+lBN6ssFbqIkq+2IeviohAEOsND52xNnUmXgjURSJbNguuuM5bIKnELTxK3TCy
	tNfoyBxWDH6wGsSgSxx/OCL9tzWUDTuS4P/W3bQGNXUxonorCB2b6ZoVXkX20jh+THxbhk/egs9
	jEelw5xY+g3Q8Wc0ShgtcFvX9TcWDs4ngR1CYmdpKJDeQdQtq/b2A0ppLv0Cg4iJO08reCbbGkD
	P4Swjt9YDCdBg5SMkdUJ74q7vocmRag0SYN1mu+C7IK66LuHkk69vZ0dnKThc7bDYvIYXlXqrRC
	4NRFBWdLaMPHV/Zn/BLgLSZyoImigia1hGL24Kkd+BrZod/l1CF92tgm8+kwyB83VOdG0=
X-Received: by 2002:a05:6402:3646:b0:6d1:f290:a91a with SMTP id
 4fb4d7f45d1cf-6d2fef25e69mr2578802a12.10.1798014483929; Wed, 23 Dec 2026
 00:28:03 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Olivier Tanoh <olivier.tanoh19@gmail.com>
Date: Wed, 23 Dec 2026 09:27:52 +0100
X-Gm-Features: Aa3M54rdcfyrpl0-yk1li90BYFQjTHPi-3wkwA24P_HyuCtsUpTKz22Cg02cemw
Message-ID: <CAM49wQuG9Bj+zvCteoBRgmJFV=c_F7x+PNkUf44UC1jFJMz7pw@mail.gmail.com>
Subject: STTS22H temperature sensor: hwmon or IIO?
To: linux-hwmon@vger.kernel.org
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux@roeck-us.net, jic23@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Resending in plain text, the first version was rejected by the
list because of an HTML part. Sorry for the noise.

I plan to write a driver for the ST STTS22H, an I2C/SMBus
temperature sensor. It has no mainline support today, only an
out-of-tree IIO driver from ST. I have the hardware, so I can
test the driver and maintain it.

- accuracy: +/-0.5 C max (-10 to 60 C)
- high/low thresholds with an ALERT/INT pin
- one-shot mode (1.75 uA), or 1 to 200 Hz output data rate

ST lists wearables, smart home and HVAC as target applications.
However, the feature set looks closer to hwmon, like sht3x or
aht10.

I intend to go with hwmon. Any objection?

Thanks,
Olivier
