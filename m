Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493394;
	b=CPFdHk3nVnma/Hz3U7D/5mFnN0IcPedklbAzJdr+hB/mzSqDydlGRBhuyyjQAeAkW6DU
	 GPzmJHXZgCd5e0yUQYAwKvEkQmozaAQnaWHL+2UjTtIiiJdneK2pvusnwszObFpUKRNTK
	 5QBr5PVW1UsXUtonc1tg0HF1+0YZ9RNBuqQCIp+n1C0ekDWAHkUMHkyQDvrEh2Pidyh4V
	 wKCTpQKIz3wTxnA6Bo9FVHR8HiC9CcFsSbMODduAbMvmmy2BkLHm2GQZqsJWHwXPdVqov
	 sUNjcm8nel5RqdgyuYJkPnDqIdkR7F9qyZEhxB6mXfXBkn2vwZG9KsA/9OPMd26pjYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OzdsJ68SvHv9bUXl+57j1tPpZDug3zHQf9fErBzAhDc=;
	b=pGMFPxEEAN7Y81eNCblg3QppjORqg5lgvPaNwheiQwLbL28dXJkVdi++eD9+kJRIlPM5
	 rhnup+GPIbLzerDG2zQlAjkGQIFIUjbprVPBzPDnTPvyV/TSl6K8rC1DFK2WbWtzfdNjT
	 RAslFvcYvKGxBz8sy72GI89I3atKc0nROEvAGdN9eLm+lBuRKc8uIVOgqjAdp5ff7U0mu
	 yM8iw2gzHrftxvcTC5Z70CwjIElf5GIXRZ+KnZz3nHZh3Zo509Uz2bxuu1JrQoUdwOxOl
	 prW5gdfYmm3oLvQkwrkYFjYMY4TWivwgl/gtIeYUdWEnoGzTwjdhOFwvpKViuwXctdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNQr9PI3;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5405D606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 07:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5405D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNQr9PI3
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a42b34e930so296445f8f.2
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 23:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493393; x=1798098193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OzdsJ68SvHv9bUXl+57j1tPpZDug3zHQf9fErBzAhDc=;
        b=pNQr9PI38+jtzBSi77JsBUGDs87wVOTKubFUYMaDW7r5n6ZuU2siTlvK6DDWBpvf19
         6eteGR6n6b+UPNd/OwtDrnvO+3DFaFKdtSC/C36ZN874S1hZ+l4DPZXe2yV25sAa7W2a
         FLxSWtinv2PcYEYitv2/SiFEmpIUodbJ47Tuk6PBXbdVOpLPyRUO+C5iDfXToNfQRGG1
         VBfxjaXFTi6GYu0boKM9wkfoSTWbnMcUkQmilFcO70hCwlqNJvfZSeHF9CWSpoCwA7ac
         H7Ahx2qEPk0nPBPv7YYZhs4A/oLFgWOFHrpVb4y8xlz2JRnw69grtp+tdMnTG42qe8SD
         xH1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493393; x=1798098193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OzdsJ68SvHv9bUXl+57j1tPpZDug3zHQf9fErBzAhDc=;
        b=KFrCb1mIRKujXssoKRO2nKP0so38OcowVbfnlZgxibcHBayZlPm4XcUI0M+N17dae5
         nnxrj+1nqFEOYlTJwtSxVTLowEYLXRZumBN+zi5CeiC1OZmhcaTZRkrEc1UgpxVZ2juU
         EKSvFyBZ+Tgcc5OhW0pqkMKlFCr27GtbtNyXnzdgaspXVcvlO7H0Z+fxpzlFbrGiTrk0
         GqQmd72fG8ZHxGkyotg6aCIRbWAcmy9H/CymRhAI/1n6r2+DoNGWIMaWUsrJkU/QhndZ
         BC+F3hRFl9x+XBVtucqikzMMVY70nZVJkD91k/opynSODuagClysrrBUzJR/yuX1x0ry
         XoPw==
X-Gm-Message-State: AB4q+uEzG0c/yG5mrIRMnrhIuwRMFIzQ2w4FYXXXCgIhHwTkYeMKA55w
	XGH9GQybx9JFBb399nkEznV6X/Bfu755LtQaLlZAPAsny5eMuFwqLh0j
X-Gm-Gg: AZFdTZcuiIL4PW/mD8t93WsM4WCEouNsXENzIVXylnULU5mO/7k6/cw3vWGJOH5Im3c
	DajgS3sDLY2ruU5GOcKMjZEIsm+oQpqTJ2gynbdFC14uBh/i4CI08T9kmDQ2ufcU52lU2VVhXA9
	W9vSSUiic/wLlXjAPZLOVF2YkxCXC1eeyny+NZmISEsQ6DCvC4/Xqv5xTQf5wq1tCHVyZ7/Y0jq
	0L//Va/KvYhyQVWK1/657EgHV2HXslu14ljYXdDkiO4oz0y6TTP7rLwQtm4oqVUzycf8/061zPb
	fTvsByzJibszPUJyv/u1AeXxUgU/kSjXmE+lVtsQe4AuFhj8NiqoEPPyctKxuYJRqsgKLLjZbEY
	G60JcKDLNrRZ9n6RcK1x26MkoPLtRAYYkokbIKPKjJiUeBvfRlAifwfoHI0h9sAjrTHf7teg/sR
	aVi6a7Pzq//8ICHKCkyFOe/PiPNSi3AXIXkjdHEO5A95xoGCI/Xe4193KFeSiaHQbYMLMHN8mQy
	/FPtCQjsCSV+M3MA/jDlp3Kd3gtmFiDk4P47rsLHjp2tEyhQinzdR+QFYFiIyW4GY6gLfwgGlXU
	8DiQtyrNZgSBiuvsibPPSF+I9MY2U1ROdgFpa/lZn7d9Cj6FhqyKsQ+U7XMkFApzjRR91tEsm0N
	R7ITTs1lF8iAaD5Icwtup6KFxWVFl+dw=
X-Received: by 2002:a05:6000:220f:b0:4e9:d57f:510a with SMTP id ffacd0b85a97d-4ec1dc6e830mr1978241f8f.23.1797493392411;
        Wed, 16 Dec 2026 23:43:12 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm11463217f8f.38.2026.12.16.23.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:43:11 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH v2 0/3] hwmon: (nct6683) Convert to hwmon_device_register_with_info()
Date: Thu, 17 Dec 2026 07:42:39 +0000
Message-ID: <20261217074242.189824-1-killallthehumans@gmail.com>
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

nct6683 still creates its sysfs attributes from its own templates and
registers them with hwmon_device_register_with_groups(). This series
converts it to the hwmon_device_register_with_info() API.

Patch 1 converts the voltage, fan and temperature attributes, as well as
beep_enable and intrusion0_alarm. The number of channels is only known
at runtime, so their channel information is allocated in probe.

Patch 2 converts pwmN, pwmN_enable and pwmN_auto_channels_temp. Only the
fan curve points and the step times of the NCT6687D-R, which have no
hwmon core equivalent, remain in an extra attribute group, so the
single-index sensor templates are dropped.

Patch 3 drops the driver's update_lock, which is redundant now that the
hwmon core serializes the attribute callbacks. The attributes in the
extra group and the suspend and resume callbacks use hwmon_lock()
instead.

The attribute names, permissions and values do not change, with one
exception: since the hwmon core parses written values with kstrtol(),
writing a value above LONG_MAX to beep_enable, intrusion0_alarm, pwmN or
pwmN_enable now fails with -ERANGE instead of -EINVAL.

The visibility rules for Intel and Mitac boards are unchanged, but I
have no such hardware, so those paths were only checked by reading the
code.

Tested on: MSI B550 TOMAHAWK (NCT6687D, EC firmware 1.0 build 05/07/20),
comparing all attributes, permissions and write results before and after
the series, across suspend and resume, and controlling the fans with
CoolerControl.

Changes in v2:
- Patch 2: only create the remaining attribute group if a channel has a
  fan curve (Sashiko)
- Patch 2: map at most BITS_PER_LONG - 1 temperature channels in
  pwmN_auto_channels_temp, to keep the mask positive on 32-bit, with a
  comment explaining why this does not happen on real chips (Sashiko,
  Guenter)
- The v2 changes were checked by comparing all attributes and write
  results before and after the series with an emulated chip in QEMU,
  for AMD, Intel, Mitac, ASRock, MSI NCT6687D and NCT6687D-R
  configurations.

v1: https://lore.kernel.org/linux-hwmon/20261216203352.18448-1-killallthehumans@gmail.com/

The series applies on top of v2 of "hwmon: (nct6683) Add fan control for MSI
boards with NCT6687D" https://lore.kernel.org/linux-hwmon/20261216142923.438942-1-killallthehumans@gmail.com/

Darren Horrocks (3):
  hwmon: (nct6683) Convert to hwmon_device_register_with_info()
  hwmon: (nct6683) Register pwm attributes through the hwmon core
  hwmon: (nct6683) Rely on the hwmon core for locking

 drivers/hwmon/nct6683.c | 1012 ++++++++++++++++++---------------------
 1 file changed, 468 insertions(+), 544 deletions(-)

-- 
2.53.0

