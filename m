Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798065826;
	b=xFzpAci4DXQQ5s7ivowA8Hd0kC4kVPE8RUJ7CESw0vhwqYAW4d2CCzbh3sKo4GRR1fQK
	 ytXim7evCtv6HBIkOx/QFKQ8tmJ1U3CBpugci+UDdcPiUQYdKiK1VdVMfntKGkp7iRj3K
	 gL9hkqpxvgJZJi1yAaFTId3Z6yVSdCaNv7ODXeSAuQ3mjYyfFe9vp1MtRULDWUVl7v7HH
	 Aq+aFgfSy2XEn8SaMhQ8u63JdVREftw01OyzBC/pe8ijEx++G4BCEnTXl3kd/IC3rWIRo
	 233XaaHRfAS0MYSfBgNevYZCqB/KqXla8rsthY+EG+xh/MEILcUGESuce9qxcgiYXYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=9vu/xStL2XhvubG+Tu12iPNQ37JLIpqBz5M9OhFki7U=;
	b=nOZOjxdVMxVPQGLOMyKjtlfqy3BNZ6a4bMSyCO4CfxyxGkyEwyz1knpA7p5WO89ihnW5
	 ZBv9PczRecoTc+F+aM9T6q10INeEfNj+TYp99DsBZCOnYIzYVbPwS9/iasEwbVm9jaWUW
	 KMIhozP6x7IpQTlKNwQ95D6LFfl6CL90vDeaCKkLgpIb8kD7fvmhudy85lv/GyYv6Km8z
	 qEObDBIDFGBP0H5TIGhHAmkVNlaAZ7f5gGsMaSODuQop4co1OMRktHD5X2SKkW7UcLAks
	 WfjCq713hUfUlo6UI60KStNQ7lMyrgYSvIBd2D6RR4LJDRrG0q/KLgX8Fxh1elRlsZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=innecco.com;
	spf=pass smtp.mailfrom=innecco.com;
	dkim=pass header.d=innecco.com header.i=@innecco.com header.a=rsa-sha256 header.s=googleInnecco header.b=GBBBj9tO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C08606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 22:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=innecco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innecco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=innecco.com header.i=@innecco.com header.a=rsa-sha256 header.s=googleInnecco header.b=GBBBj9tO
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso617301137.3
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 14:43:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798065824; cv=none;
        d=google.com; s=arc-20260327;
        b=oAQDOyfmodR/2rid5AUq8YmPfhdihYt5SWNmfqmFlUGlcDcxzZP85yPzgqvjrHhUy3
         S/sgPwPR8rZPfwIlE/sXddBE6y+IdvNuo4y3CI1STPwwDHngrdJynmGam9uTTuVjQjBo
         tWsoSFcYfU67PrODIkhhVcm/eQTRlPmvc/LB6BQWnvz2JHWX+aSCbNdfIBhpTuHFD2uX
         APt+aVm3DoMqV9rBeT/k2x4pCtP8RSRRM6QaJLQjvtKkurW6ZfO/yUIVjI87G7f79+ma
         +Uh/gQX6fjexd/pU7UAx/8EEcwb9TQO5aNFCMZkHrkSkmdQ+EHmM1yFf6uvgPkt1x5R6
         8Azw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=9vu/xStL2XhvubG+Tu12iPNQ37JLIpqBz5M9OhFki7U=;
        fh=RMsWBsZ6SZ6r9IVm942FKhkB5XsUuU602NFjH0Mdz/0=;
        b=oMvhAL4lS8RkS4mIIYL9XyXBdz+d+6A6ABGBsSjTlkiA4qtOLwAvcNZJS/jiF53t7F
         CiXfFh/OWJaPa1rjwDzyc02cg2CVPYGAnJObd4tKJ+qQ/DphLKHDZ1cNDjzd/ns0FEnx
         eCJbFksXvsEv8AlS6KTJZPnMK6Ie9zaGNbgf/GvmdoLj51sqQS88T9Bgj5zmb0ESVyl2
         s6JzhzEqqc/KQqjTrdpdT2YtYZZ2rTctdobUK746Q/MbFae5iOLoq8SVD6DaV4qK/YMl
         IUZrxQl4OQTHfVqxV6hHVjnUyK4ybBCAkqkfyLVxrotU/TbzumhBo9z2iX9x7tQiKiQw
         o9/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=innecco.com; s=googleInnecco; t=1798065824; x=1798670624; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9vu/xStL2XhvubG+Tu12iPNQ37JLIpqBz5M9OhFki7U=;
        b=GBBBj9tOEgItv7uMiDw7Qwkq4u6ukse8olY5xYYGzMRm+AurcnGjsDOrTTLNUtpg83
         SN1ckqGoe69GkD5iHn6gBAKntHDEaFTuS90pu1dvG4DmEjVAjqQwYkj05mSuS/72KcTa
         yGFHSlbL3JexqZKpDceJ/dx9As4RjF0uyYfWA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798065824; x=1798670624;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9vu/xStL2XhvubG+Tu12iPNQ37JLIpqBz5M9OhFki7U=;
        b=wz8uWg9hYHRMEyXXIhRBDeFCTRCAliwkJ5xpwTd4eJ+WNyDxr3dkaxHuHuiisrNqv2
         NSexCAVVuCehffl9JwqFoonefkfx/LSxWHt1h/LZ3wjvKUijUA8FTSNeMiQ8IwpgPRT+
         c4SyeTQ2UEEci3lcxRtyR1kpsVDsOPUqQFyLnpygy55Rt1VaG2+mAl5rC3nRC6KFj7Ep
         whZx4KvRmtGYadJlIQy7+llPPCxXsuPAXcv4AcSUNkFMy3WQuku4UhxICuOYAZL2A+Wr
         2RWG73ZEtGE9ug6DWeZO4201pwb4t2aWivx6pHBJLN/e/Da5kNfJb7PLAtibRMFmeT3y
         h5zg==
X-Gm-Message-State: AB4q+uH/fAF1Uj7UhYIxFOsUpsya+KnV7hH0dTtos7g1X40s+10rITYk
	iKkJ54/7FpAHhpKJBa9fsjuAOpH8DGgRt4MOMfG9A2NjlkTKLtuRCyyHJTSsXOC+1mC27XZ+rML
	/PXYq/s3tq8M0tV9EMdwTKsX/rwX01P1EH/zWwP4sQXoZYn73Yu617w==
X-Gm-Gg: AZFdTZcL3TzHRIzHufXXhnwlO09syPdkbiMUV+csR8f60mHuDUksS7dQu1RyA17Cj1n
	42TuRa6pQ7nS+P3K0A63foyGJRfXevA1fEt17pZgkuO1cABW/2bGth6NSVGqc5tH/N+aMlHHwk5
	qSUFFAeJfFDSVSrtAUjdnT71FJcpEEYiKI4FXX6QeGUDQLyy2yLVRGUmsghNt6warAx7sSRZbqV
	nbhpbZXIlATxAf/rJ2gF1sZV3vU93a6/R31XRs3FY6leMIqx6lgGxB+11G6qziD72ELUpMwMGNn
	/CZxtA8eBAeH1K0YJ7mWUKT2vkkS0C00CGv/2b+R7XFMnyCdebVDuAS8wKYkojaXsJAemAoxHgv
	Zu31u+WuRxVqLb+x5SpBvn6to1GRG6xFFOQzVRM6jXXtv9ixXu3a6xbwdebNhNRhnJ92w/8ffLc
	FZ5XTWE4HmMDLkWjOQoWpgejTchuMpNn9g9OTpmaqBkQDVJIncXhRUtQub6Ds8+luuDIIuerNcv
	CH9PPpRD76WqPJsO66uOYAWt5vhf/XYu+mvq5SRhpzXcKMX2KBNfJT0KQo=
X-Received: by 2002:a05:6102:5111:b0:7db:867a:ef6d with SMTP id
 ada2fe7eead31-7ddc000cdd9mr2429115137.15.1798065824606; Wed, 23 Dec 2026
 14:43:44 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Pedro Mac Dowell Innecco <pedro@innecco.com>
Date: Wed, 23 Dec 2026 22:43:18 +0000
X-Gm-Features: Aa3M54r0S7anZVr0yUs_qM9ZW3xW0TM7HVKSImCKgAjCLMamPgTwQXrve0tDoyk
Message-ID: <CAMPEZVKJFg4WoA2rDEYX+SGEYkx5hfmZtqYztcsXz=0-M_vMzQ@mail.gmail.com>
Subject: [BUG] hwmon: dell-smm: Incorrect fan speed readings on Dell XPS L702X
To: linux-hwmon@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I noticed that my Dell XPS 17 L702X reports fan speeds between 73,500
and 117,180 RPM under Linux.

Setting fan_mult=1 fixes the readings.

My system details are:

- Dell Inc. / Dell System XPS L702X
- BIOS A19 (unlocked menus / mod)
- Fedora 45, kernel 7.3.9-300.fc45.x86_64

I tested the driver with and without the parameter, with dynamic
debugging enabled. In both cases, the BIOS returned the same fan speed
value (0x0992, or 2450).

The readings were:

Default configuration    73500 RPM
fan_mult=1                2450 RPM
Restored defaults        73500 RPM

I also noticed that the nominal fan speed query returned:

SMM(0x04a3 0x0000) = 0x04a3 status: 0

There were no further nominal speed queries after that.

The workaround solves the issue for me, but I thought it was worth
reporting in case it affects other models as well. I'm happy to
provide additional information or test a patch if needed.

I used AI assistance to investigate the issue. All measurements were
taken on my laptop.

Thanks,
P.
