Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034469;
	b=khciF7/0P9UurF0HCkZva4o1shSJP9xYF8+wI2xsv55m5cJX+QmX2cWj1qsYMcBNcbLF
	 tKIuin7RVzmFcMm6GG5BqORt7mrXYIUSSzf5GqE0RmUUo4vdSeXWyWKeeMDYcWtCySuPz
	 iof6oZeqAf4T0ORwGEQ2CEcGr06FmLK/u1/bM8Zd3uBkff6SCaXNwyfWsrMoHHxyVAAEj
	 bhTHrtr/rgB8gSBZlAd/Dep5lkiuSGa0Ps0N/R/cf89bJ/HqGDk6I8IfVIT8S/mUT4SRg
	 /TwSygTOUGGssQmxO6CbVWbTfYlYugXDyqM6nFuewUG46POYyagb9NymirgYakR/mTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d/WTDodcW8Ff7adanJdoFWomz493Z4eSmeLadScx1jA=;
	b=lq+UHgjMx9KNe6HYYtgJWMOjH7T2qXmakrRLOuTncFT4OSnv86lKicMnVdVxI/KuRMmZ
	 tXpEUf1ECRijwBm2zMDMBStgfhxq1vhfOd0joJ39/074MbClTc+Wl9vCg6I1jI01zvnfm
	 bBsLRm5m+/zLe6dyay41mzw3ePvlvflEEtZJfEyCLXTgSjEdsFUUjZ8AQvOcAnoTAppaf
	 ak9Hu7/sAxJtDJwSj5/rusFbAleMOh4Lc+9yqJwD6SnGpd+B0PNRsr/l/lhYRk7lznAOc
	 vMcWyE61n8Wv5Xl3uLsz3WoklNbIKKYEitK/5OStEFFFQ2A/3nQJ7qSLG94TUG0Tdvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=rqamCmCk;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6573D606A32D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 00:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6573D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=rqamCmCk
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl35Ts7z1XMlX7;
	Sat, 12 Dec 2026 00:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:x-mailer:message-id:date
	:date:subject:subject:from:from:received:received; s=mr01; t=
	1797034458; x=1799626459; bh=d/WTDodcW8Ff7adanJdoFWomz493Z4eSmeL
	adScx1jA=; b=rqamCmCkneCegujV1gD6uMbhsoMbMQw9CCqTeRGDlkxWCrY9T0b
	q+izGpiDylK8kyCmz9XSYafZjdQsE44Pe/VGwTJPpHaOu+1rfMPVHbaf3VDgd2Fy
	/NkrRrpJURVgcGnUT1r88Q4ZxT2GIZX8JuB/ZKlN8GNO425KVez3wzQpO31C/tIk
	Sxg7FuIFK/vraCOSRs+BuTpB4bLUfO9k1LnWZAR1fDcwXCInSUuS3YhVGiD/Lj9d
	Kp697uRnxiSMV2qAs5V/rJQRPJRNk/x5vkXvGle+LzYdNe/OAKwENrHiH2THkXAs
	XmQybpvXl02CZa06PCbHWk5yH2UYgttLabA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id b4ZQGnLQnhOC; Sat, 12 Dec 2026 00:14:18 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRkx4WQzz1XM30w;
	Sat, 12 Dec 2026 00:14:17 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 00/23] hwmon: (npcm750-pwm-fan) Fix bugs, clean up, and enable context analysis
Date: Fri, 11 Dec 2026 16:13:41 -0800
Message-ID: <cover.1797033821.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hi Guenter,

This patch series fixes several bugs and locking races in the Nuvoton
NPCM7xx/NPCM8xx PWM and fan driver (drivers/hwmon/npcm750-pwm-fan.c),
cleans up the driver and W=3D2 compiler warnings, and enables
compiler-based lock context analysis.

Bug and locking fixes:
 - Patch 1 replaces a reused stack buffer passed to devm_request_irq()
   with persistent per-IRQ strings allocated via devm_kasprintf().
 - Patches 2-4 and 10 serialize fan_cnt and fan_pls_per_rev reads in
   npcm7xx_read_fan(), register clears and capture setup in
   npcm7xx_fan_polling(), and fan channel enabling in
   npcm7xx_en_pwm_fan() under the per-module spinlock.
 - Patch 5 initializes cdev->data and cdev->pwm_port before registering
   the thermal cooling device.
 - Patch 6 parses 4-byte-aligned cooling-levels DT properties as 32-bit
   cells per the DT binding, falling back to 8-bit reads only for
   legacy /bits/ 8 nodes.
 - Patches 7-8 bounds-check DT PWM channel (reg) and fan-tach-ch
   indices and widen the fan-tach-ch loop counter from u8 to int.
 - Patch 9 skips cooling device setup when CONFIG_THERMAL_OF is disabled
   so probe does not fail with -ENODEV.
 - Patch 13 passes &data->fan_module[i] as the IRQ dev_id instead of
   computing module =3D irq - data->fan_irq[0].

Cleanups and warning fixes:
 - Patches 11-12 convert npcm7xx_fan_isr() to guard(spinlock_irqsave)
   and group each fan module's spinlock and comparator state into
   struct npcm7xx_fan_module.
 - Patches 14-15 free the temporary fan_ch buffer on return with
   __free(kfree) and drop the write-only cdev[] array.
 - Patches 16-21 fix W=3D2 -Wshadow and -Wunused-macros warnings, use
   dev_err_probe() for clock lookups and dev_info()/%u for the probe
   log, fix identifier typos, and clean up header inclusions.

Compiler context analysis:
 - Patches 22-23 add __guarded_by(&lock), __must_hold(), and
   scoped_guard(spinlock_init, ...) annotations and enable
   CONTEXT_ANALYSIS_npcm750-pwm-fan.o :=3D y in drivers/hwmon/Makefile.
 - Enabling context analysis lets Clang verify at compile time that
   lock/unlock calls match function annotations and that __guarded_by()
   members are accessed only while holding the protecting lock (see
   Documentation/dev-tools/context-analysis.rst).

Note that the bugs and races fixed in patches 2, 4-9, and 13 were found
by code inspection and have not been reproduced on hardware. An AI coding
assistant has been used to prepare these patches and also this cover lett=
er.

Please consider this patch series for the next merge window.

Thanks,

Bart.

Bart Van Assche (23):
  hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
  hwmon: (npcm750-pwm-fan) Serialize fan_cnt reads in npcm7xx_read_fan
  hwmon: (npcm750-pwm-fan) Return early in npcm7xx_fan_start_capture()
  hwmon: (npcm750-pwm-fan) Serialize fan polling register and state
    updates
  hwmon: (npcm750-pwm-fan) Set cooling device fields before registration
  hwmon: (npcm750-pwm-fan) Parse cooling-levels as 32-bit DT cells
  hwmon: (npcm750-pwm-fan) Validate DT PWM channel index
  hwmon: (npcm750-pwm-fan) Validate fan-tach-ch indices and loop counter
  hwmon: (npcm750-pwm-fan) Skip cooling device setup when THERMAL_OF is
    off
  hwmon: (npcm750-pwm-fan) Hold fan_lock when enabling fan channels
  hwmon: (npcm750-pwm-fan) Use guard(spinlock_irqsave) in
    npcm7xx_fan_isr
  hwmon: (npcm750-pwm-fan) Group per-module fan state in a struct
  hwmon: (npcm750-pwm-fan) Pass fan_module pointer as IRQ dev_id
  hwmon: (npcm750-pwm-fan) Free temporary fan_ch buffer on return
  hwmon: (npcm750-pwm-fan) Remove write-only cdev array
  hwmon: (npcm750-pwm-fan) Rename _data parameters to fix -Wshadow
  hwmon: (npcm750-pwm-fan) Remove unused register and bit macros
  hwmon: (npcm750-pwm-fan) Use dev_err_probe() for clock lookup failures
  hwmon: (npcm750-pwm-fan) Use dev_info() and %u for probe log
  hwmon: (npcm750-pwm-fan) Fix identifier typos
  hwmon: (npcm750-pwm-fan) Clean up header inclusions
  hwmon: (npcm750-pwm-fan) Add lock context annotations
  hwmon: (npcm750-pwm-fan) Enable compiler context analysis

 drivers/hwmon/Makefile          |   1 +
 drivers/hwmon/npcm750-pwm-fan.c | 448 +++++++++++++++++++-------------
 2 files changed, 267 insertions(+), 182 deletions(-)


base-commit: 4ec72f133408234710423aa2978cb6645137ea93

