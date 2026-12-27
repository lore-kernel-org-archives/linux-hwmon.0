Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403406;
	b=YlWw7kAPbQKiV1IUzIVSmwIUPHM5GQRMAVUpk8hG+cr3FIjTEa4+FxXFLCGM385mwyp6
	 CsoShVaNIlZi1LBl0m1jqM0QRzWe1MjfcFb3DyDjsWjACqbvZEWF0bruFZYZUTAxEdp1C
	 eT31oO3v9GRuNJkCUd8PhbcmvjsChbLOZ2jcHvwMd4869o1pFwFYdwczXypkCcCqCSdiv
	 OXpnLKSGQl7EWizW87VF1n+E5Q1+I7r5FscZbfxhT9k886XzdolvtuCtuY3mGNWJ2D1Qu
	 DLOlmFqolerAsYsNn0Fa3X0NvCA6gn4GIsN+ll/MN+VkDh1HIu2mqXmuGjm72aa/IWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=f2PEWepvwcD9BsJ1Cql3e9hF0q12zLURAqxmAiCzBDs=;
	b=hT42tQ73r/dQe/aIYokAoMD+iIP5lB7e4OrNcfqnsmTOAM0zwAzsvEAn8+myGhWPFtdE
	 CfZrumf0gS8Vmamgr9jS/jJmBAuf+l/3U0Ss3p2ysAg2G8ew+CktHcTiBsmy+QX6OrOH1
	 kxDLgxYTJwtFLT4pyAzhQ/A4wBWr1G/OrZXBDanxtoYxTISGn94jmWGeNf3MK/tNZxJqh
	 yVswjSVxpaP2dnQXnGxL+2w+7vy7NtIY6aca6TFqoN17socLXPCE01dVPcqVpyjxKrwdb
	 eGD1XxPHApdscVA0Qm9DYNEr0nKXLTwyTZyzObfyuwew2Tari21asc7VsNDymNy68fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9Qn2IFu;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D53E606A31A
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 20:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D53E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9Qn2IFu
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce41378f809so3647490a12.1
        for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 12:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798403405; x=1799008205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f2PEWepvwcD9BsJ1Cql3e9hF0q12zLURAqxmAiCzBDs=;
        b=s9Qn2IFuK4aM4PzTZjAk3ofM86VNYyNBalzdCj9uDkaIWZzAdRbdjX12YlgVzw0xQ+
         Z/ff1PZ9p2Vq1qkhHWOX6BmVfVPYmz+1JyakFomANor5k0ugJEKVXuC9Z/YHUI97Eptu
         OO27BryIYke6Ec8VRNhM3cxqGrxjGycrJu0pdiHGgDZqdOrpm6DdMw3gqXyZrrMmWSRh
         pJ9edLRWo35v01uj1FqfD4lR2KfPH8C90IMumQUGttPJnXZL4QVeMNTMTY5xoH3MlwAY
         WXVSkyc/a6MmTARFGk2zaNZ3HvPSU6DKksk+Ay0lFSSINgccdzLO5cqCevdGb8b7G2HG
         BnOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798403405; x=1799008205;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f2PEWepvwcD9BsJ1Cql3e9hF0q12zLURAqxmAiCzBDs=;
        b=wa8ur9Ws7nQZjIunTrQVgHWW0IozmZXq/UsLm1MOv7n8/AtxJuKM046cBwyiry2ZLo
         Rq2QNALlLBQeQvYwXF0GVamxTZHAJQAsv332uAt8OwbwvRJR2qkqD7zFVAn8r3kslR7X
         S0cWyMYnntkXNhV5/QkvaHFJnpdsmU1HPoqfUCPVaj20tI1BH0ziqs4bknMuRg74sGZF
         fFEeOhAX6q8+6/A0QrGZEYhsJCvEyWdxHmJuJmdUFgtQ4kArRu5TrbDK3gCL64SB27tf
         j0lvSSJu6vlFktPN2O2HZHMbkceXPQTwmW+cbv/PNLIHaU46xT5w8OPjKhAX5JwzfOV3
         AUeA==
X-Forwarded-Encrypted: i=1; AL+hErGGZcfeaO6cVpSB4lLLdMnpkURJB3tjzQjdviYtVLoYJuy3EOiNBvz+UaMVa77xmKIdAePJvsxne4MRHg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNXy/qD/drB7ODnMYJJ//PgNuhpHlyI2DYyc8yXnnrFcUo5GrD
	R/1rp5mUdC+pEGw+CoAFn5WsuyuC430WsZrpNrvxbvDCMHXP6d7mPhqFh24u8IKMkjs=
X-Gm-Gg: AZFdTZe+tMJPC+ULdb7LtG7wV+8z9FVjdxnNMlNrklmiQzfSUUk2JyHwXhIqJ0ydBQZ
	HckTrVm91nxaUHSKyQNtchpW/h6lB0RMkfKxLJWH7eayPKQ4ttZaokKY/GiIiSaG3bGZvT65/Ix
	sSmwlKM3hXUsbZjbzeO6K44ayjY+cFLoj1nVI4wklPPjkpMVwOYwWFlTi/M/SvmSbIJfpGbOki/
	Y9xq8fx1q66T3qOfkEBMC29cTAuZDV2txDM4D/dRQlhEMOEMxaTe+xRzfBDYTCA052rZReg8WRT
	LV5Z6Q7Tw1RFk95TwqT/VdDcKeYLRawIZVovb/jZwYmXysIQJqOqL+Pa9sxpu6lRkj+qTX+iact
	8bnc2phK3FbjwzMOwWcNy4BLCn7pTp1Q1tBhDaoUHdbG7Ci0glsgAy8G1g6TfjWR+MVcaIqQ3ho
	AGtg1K1A56myTYNHhMNQ02wqg4nDuYBD3s9v4PRqWSNghgaa4v/7/s6/Hyq+z2IX19Q/cfdXtX5
	wa0zwahb1uzMbiGTMryroymQdOcHnjsI0PAoeCpqL22wlXJLj4x6du1Fitqt/3UQDNf0OWcEJ2L
	eA5K1KLWhHhI8u6tQOigrF9aBCanYE4Xm1pS0WQYteSBSyULTBlGI4dfpPxRFkHVbyUh4ZCiq8F
	6bKvQ4N2aZmWs2cE=
X-Received: by 2002:a17:90b:3c08:b0:3bb:c133:3f48 with SMTP id 98e67ed59e1d1-3bbc1333ff9mr15305566a91.50.1798403405236;
        Sun, 27 Dec 2026 12:30:05 -0800 (PST)
Received: from localhost ([2401:4900:1c70:3359:5b91:155:5482:cc00])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm4045653a91.6.2026.12.27.12.29.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:30:04 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	Jia Ston <ston.jia@outlook.com>,
	Aditya Dash <mradityadash@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
Date: Mon, 28 Dec 2026 01:59:39 +0530
Message-ID: <20261227202939.20557-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <83eea112546b652876fd338b3c7a45b6a7a12202.camel@rong.moe>
References: <83eea112546b652876fd338b3c7a45b6a7a12202.camel@rong.moe>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Rong,

On Thu, 2026-12-24 at 21:21 +0800, Rong Zhang wrote:
> Did you mean the read-only driver will not expose pwmX_auto_pointY_temp
> for the time being?

I only meant pwmX_auto_channels_temp. Also, I am skeptical about
read-only pwmX_auto_pointY_pwm without the temperatures. For now, I
prefer returning -EBUSY while the firmware runs another thermal mode,
as it doesn't use the stored curve then.

I have come up with 3 choices which I think are appropriate:

1. Only pwmX_auto_pointY_pwm, and the temperatures later.
2. Also pwmX_auto_pointY_temp, with the temperatures of one sensor.
3. Also pwmX_auto_channels_temp, to choose the sensor.

Based on my research, Legion Toolkit and LenovoLegionLinux both call
sensor 4 the CPU and sensor 5 the GPU, but they don't agree on sensor 1.
We need to know what sensor 1 is, and if the EC uses all sensors of a
fan or only one.

Mark, Derek, could you clarify this? Is there any documentation?

> Adding a new component binding should anyway take up a dedicated commit
> :-)

Done, binding lenovo-wmi-fan is its own patch now ;-)

> > - 16 of the 32 dumps with Fan Method have no Fan Test Data, but
> >   Capability Data 00 says that the speed can be set. [...]
> >   So I'd show fanX_min and fanX_max for these fans, but no
> >   fanX_target and no pwmX.
>
> Ack.

I found one more machine during the research where the new range is
wrong: the Legion Go (83E1). It has no Fan Test Data, so the driver
would take fanX_min and fanX_max from its Fan Table Data. But that
table is the same as the one of a LOQ 15APH8 (LYCN50WW), so the
Legion Go would show the fan range of a LOQ, 0-5200 RPM.

I looked at 10 dumps of the Legion Go (all dumps are on my page [1]):

- On 9 of them, the driver can detect that the Fan Table Data is wrong,
  because Fan_Get_Table returns 10, 20, 30, ..., 100 in SensorTable
  there. Then it doesn't show fanX_min, fanX_max and the auto points.
- On the oldest BIOS (N3CN26WW), the driver can't detect it, because
  Fan_Get_Table returns levels there, like on a LOQ. So the driver still
  shows 0-5200 RPM. Reading pwmX_auto_pointY_pwm only gives -ENODATA,
  because GetThermalMode doesn't return anything on this BIOS.

Is it OK for you if this one old BIOS shows the wrong range? A fix now
means one more commit in the series for you guys to review. If it's not
OK, I'll add the quirk table from your other mail now. Otherwise I'll
add it together with write support.

Two more things about the range:

- The Legion 5 15AHP10 (RGCN27WW) has two maximums in Fan Test Data,
  5400 and 4383 RPM, and the firmware picks one of them. But its Fan
  Table Data goes up to 4600 or 5400 RPM. As we take the higher maximum,
  a laptop with 4383 RPM will show 4600 or 5400 RPM in fanX_max, and
  users can also set that speed. I forgot this case while typing my
  last mail.
- On my LOQ, 0-255 in pwmX means 1900-5400 RPM with your v2, but
  0-5400 RPM with my patch, because Fan Table Data starts at 0. So
  pwm1 = 128 changes from 3600 to 2700 RPM. I think both series should
  go into the same release, so that users don't see this change.

> Ack. Our driver(s) are just shims between hwmon and WMI. If the WMI
> methods do not provide an approach to verify the data's validity, we
> simply trust whatever the firmware reports.

Personally, sometimes I feel like our driver(s) are just a combination
of quirk entries xD, but it is fun.

[1] https://punnay299.github.io/lenovo-fans/

Thanks,
Punnay
