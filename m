Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453248;
	b=duKCY217QbVgUKrBRmNCFj3TPohn50+E3r8cSabklZH3f6fWazsAlwNIaJaMoi5D3rzo
	 Iyics1RJazaqk54a4mNBZL2pzSXVL7Uxw7sZHXjdJSFb3nu/pJYYyNDqa/uROQHLJQ4J8
	 nrx/sdJPVUjmGouM7hwGzJ344LKZYVaXtlAQM1QcIjSn3BmRwJSbxF+O0je+uYMuwvdwL
	 Y8g79kS565bu7sK6KCyR6LWNRvCx6uOLs0hnQVAU/prQMQXw/JNlmTIqDh4g7DvGygntv
	 B+TlTthZusXIXgr9lh5n1nr2BDKny7bFU48eVe1291CybE8u2+qqGGhXYCqPfRfdjPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=A+6CGfJfK1ffjHj2sA3GX7Cs7XRJez/JpuGiqD0MdB0=;
	b=bcPL1cVnbwZJiIm3ZxR5NmdjDXFGyTdBhZk7lILIIJP6SBvNtePhxcylIv1D+QmH5y+3
	 oLPQZoqfBFzZydOpR6Qa3mAqmk67DKh6LOFw9Tn6k7IxB1uMAyBAXQjtpuJ5CsR7VHB7w
	 uB0lRWkjrBW8RdxGScadPFsajYNSLpxts0PMfiiCJokRNHVRq8sHfxVfBs+Pdk3nRPtiv
	 xFOsOv4s/aPguNNWCrop3KtmVL3OVI63UF9g9SFrg94aGzKlII9Qlgu+9u19CMrxFUluE
	 Ta6EDBOLiy7fbEAIwF6Xe2axyp/8udixPGMMfgZxWtR5WAHwLDRNe3Ax7dX4vCQ50FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTjyfm5T;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC11606A69E
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 20:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC11606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTjyfm5T
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2059398f8f.0
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 12:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453236; x=1798058036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A+6CGfJfK1ffjHj2sA3GX7Cs7XRJez/JpuGiqD0MdB0=;
        b=NTjyfm5TuoYf/kvQXVBEKfP0xvMassNZJWmcWee37FA16mgceQqmnt6WS7r6zFpwhJ
         dtbySjYeiq4cWoV2HuqD0cNEUIbdoYjhOjhsxYd3byznSa/jMPU76bvUnODSZyxZk8O3
         YrD3xiJIrev6tpwr4eezOFQgMDWgjkT0lcHVv1TYEh4YezMOXH0yIHiL7+/zLKbNmQN/
         CDPWHqFlRjYJnyB7h/GoPklg6LwJytioZLR6DR/TugAwZI8XW4Obs0Vw3EKtcS0TdlJ7
         DWBUsgSOi0IOIg5/2MYWGQ4XYtXAlQOZTKhwptvROHiBRxKJtBMj6Au31hDvKhohcagE
         mXHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453236; x=1798058036;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+6CGfJfK1ffjHj2sA3GX7Cs7XRJez/JpuGiqD0MdB0=;
        b=1MJLnk8mOhyehymeXtmzYpeDTKBX4i4vWeRy9TOa+LlqlJmrKvOzA0wI3cykX+PkN3
         SzlDDAbLv2lJcDsulx3NcNlwQELhz7AUS0AI3JuXQxlRzWQvb0fDmQfji/cZxSMDWDx1
         sVB9qBlzfy0zSaED3AvPyNSTLOzWlX+FaX6RA69Gj7IaBtuyml3Fe2QfJwQ3D/wLkr+l
         pG/5g/CISoPVMBx/l69AezTyenbj0xfnIBZbTorSXB7Azqb71pQF0WFi5TJqth7pY6JM
         yb7Db5HksDZ1LEpUEkWVD5ecK1LWcnl1HaLevX1g10By5yRlFCR/mQL6LdQSQfCaFrAX
         wfzA==
X-Gm-Message-State: AB4q+uHrcd6YH6w6CuQ69QmnDP1Wb9vHkG+BngrWPUZgZg+zgHyVaRMx
	TNzhr0E1MLuIjrZ6p9k4qUZa+zJFcbh4XHqS7LsrdF4lG0mOYivvongz
X-Gm-Gg: AZFdTZd0z3QuEnCPhELe3EezyiMeiWi//V/y3tTZzFV8DdMoqIpjYK6NJWGEJRSEeOe
	CvbGS1wXdArhQd8ZW3HC1k9AEglyQ/uDWHALvr7QB34eh56LcZmxTBj82+7h4J7W6NzfJGTm6Qp
	pO/5pP6/bTYxZ11RLyT4zVAGe4JelKh55gJJghCMHiOqz6zj82UB52pk0mStBwLhzU9sc3FGCEA
	/xP238GMPnSJMv6XPt5JNPAYEUjW+E94/ETgcgCMHxA18RH3uERg63uNpgqeb3vH7prIuD+T76w
	elDH1eEelf6auxI6QiXAY85NLafJB3yE3e5nDK6FoM+yRT1xRuykmdGaSiNfABrX7sQmacloYnX
	27QCwV04HDS8XBXFIiPvoXXsvbpKo1U9r4C2XW4yNPMIBgriznCyW7iI+ef20FWdGIs1IejYweG
	WCq9DkCGHwhonlC4GPnrkCMyLWS2V9et69syoe+vz/GrLbFQXG4Ni64MyCD8LogRV8wACNcISj4
	BbHdSP8Q3C0OXKC1c/o83P6c+wVZFBzNAULUxvg+YIPrcflHBA3m/1ODCmQIItINX4AU9el7+Ck
	KHdzONCcuiDNF1QZJ+1j9uOtcCOv6z+vg/oE3qxCncu9BUluuS228BTtQRYQB213A8+3rtX7E9a
	M6XTI0IxGMlfKHG1L/shcSFDvAV+J9gE=
X-Received: by 2002:a05:6000:4b1a:b0:4a6:d298:8328 with SMTP id ffacd0b85a97d-4ea5cea91a0mr7970048f8f.54.1797453236423;
        Wed, 16 Dec 2026 12:33:56 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm7676556f8f.48.2026.12.16.12.33.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:33:56 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH 0/3] hwmon: (nct6683) Convert to hwmon_device_register_with_info()
Date: Wed, 16 Dec 2026 20:33:49 +0000
Message-ID: <20261216203352.18448-1-killallthehumans@gmail.com>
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

The series applies on top of v2 of "hwmon: (nct6683) Add fan control for MSI
boards with NCT6687D" https://lore.kernel.org/linux-hwmon/20261216142923.438942-1-killallthehumans@gmail.com/

Darren Horrocks (3):
  hwmon: (nct6683) Convert to hwmon_device_register_with_info()
  hwmon: (nct6683) Register pwm attributes through the hwmon core
  hwmon: (nct6683) Rely on the hwmon core for locking

 drivers/hwmon/nct6683.c | 997 ++++++++++++++++++----------------------
 1 file changed, 456 insertions(+), 541 deletions(-)

-- 
2.53.0

